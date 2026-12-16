const { initializeTestEnvironment, assertSucceeds, assertFails } =
  require('@firebase/rules-unit-testing');
const fs = require('fs');
const path = require('path');
const { setDoc, getDoc, deleteDoc, updateDoc, doc, Timestamp } =
  require('firebase/firestore');

let env;
const validProfile = () => ({
  displayName: 'Evan',
  injuryStartDate: Timestamp.fromDate(new Date('2026-04-01')),
  timezone: 'America/Chicago',
  amCheckinTime: '08:00',
  pmCheckinTime: '21:00',
  notificationsEnabled: true,
  createdAt: Timestamp.now(),
});

const validPain = () => ({
  timestamp: Timestamp.now(), score: 4,
  locations: ['neck'], quality: 'sharp',
});

before(async () => {
  env = await initializeTestEnvironment({
    projectId: 'demo-recovery',
    firestore: { rules: fs.readFileSync(path.resolve(__dirname, '../firestore.rules'), 'utf8') },
  });
});
after(() => env.cleanup());
afterEach(() => env.clearFirestore());

describe('user profile', () => {
  it('owner can create valid profile', async () => {
    const db = env.authenticatedContext('alice').firestore();
    await assertSucceeds(setDoc(doc(db, 'users/alice'), validProfile()));
  });
  it("cannot read another user's profile", async () => {
    const alice = env.authenticatedContext('alice').firestore();
    const bob = env.authenticatedContext('bob').firestore();
    await setDoc(doc(alice, 'users/alice'), validProfile());
    await assertFails(getDoc(doc(bob, 'users/alice')));
  });
  it('rejects profile missing required field', async () => {
    const db = env.authenticatedContext('alice').firestore();
    const bad = validProfile(); delete bad.timezone;
    await assertFails(setDoc(doc(db, 'users/alice'), bad));
  });
});

describe('pain entries cannot be edited', () => {
  beforeEach(async () => {
    const alice = env.authenticatedContext('alice').firestore();
    await setDoc(doc(alice, 'users/alice'), validProfile());
  });
  it('owner can create valid pain entry', async () => {
    const db = env.authenticatedContext('alice').firestore();
    await assertSucceeds(setDoc(doc(db, 'users/alice/painEntries/p1'), validPain()));
  });
  it('rejects score > 10', async () => {
    const db = env.authenticatedContext('alice').firestore();
    await assertFails(setDoc(doc(db, 'users/alice/painEntries/p1'), { ...validPain(), score: 11 }));
  });
  it('cannot update an existing entry', async () => {
    const db = env.authenticatedContext('alice').firestore();
    await setDoc(doc(db, 'users/alice/painEntries/p1'), validPain());
    await assertFails(updateDoc(doc(db, 'users/alice/painEntries/p1'), { score: 5 }));
  });
  it('owner can delete their own entry (needed for "Delete all my data")', async () => {
    const db = env.authenticatedContext('alice').firestore();
    await setDoc(doc(db, 'users/alice/painEntries/p1'), validPain());
    await assertSucceeds(deleteDoc(doc(db, 'users/alice/painEntries/p1')));
  });
  it("another user cannot delete someone else's entry", async () => {
    const alice = env.authenticatedContext('alice').firestore();
    const bob = env.authenticatedContext('bob').firestore();
    await setDoc(doc(alice, 'users/alice/painEntries/p1'), validPain());
    await assertFails(deleteDoc(doc(bob, 'users/alice/painEntries/p1')));
  });
});

describe('owner-only delete on every entry collection', () => {
  const entries = {
    painEntries: validPain,
    symptomLogs: () => ({ timestamp: Timestamp.now(), symptoms: { headache: 3 } }),
    checkIns: () => ({ timestamp: Timestamp.now(), period: 'AM', dateLocal: '2026-04-11', overallFeel: 6, mood: 5 }),
    activities: () => ({ timestamp: Timestamp.now(), activityType: 'walking', effectOnSymptoms: 'helped' }),
  };
  for (const [name, valid] of Object.entries(entries)) {
    it(`${name}: owner can delete, others and signed-out users cannot, nobody can update`, async () => {
      const alice = env.authenticatedContext('alice').firestore();
      const bob = env.authenticatedContext('bob').firestore();
      const anon = env.unauthenticatedContext().firestore();
      const p = `users/alice/${name}/e1`;
      await assertSucceeds(setDoc(doc(alice, p), valid()));
      await assertFails(updateDoc(doc(alice, p), { timestamp: Timestamp.now() }));
      await assertFails(deleteDoc(doc(bob, p)));
      await assertFails(deleteDoc(doc(anon, p)));
      await assertSucceeds(deleteDoc(doc(alice, p)));
    });
  }
});

describe('check-ins idempotent ID denies double-create', () => {
  it('second create of same ID fails', async () => {
    const alice = env.authenticatedContext('alice').firestore();
    await setDoc(doc(alice, 'users/alice'), validProfile());
    const ci = { timestamp: Timestamp.now(), period: 'AM', dateLocal: '2026-04-11', overallFeel: 6, mood: 5 };
    await setDoc(doc(alice, 'users/alice/checkIns/2026-04-11-AM'), ci);
    // Second setDoc to the same path replaces — but since update is denied, this should fail
    await assertFails(setDoc(doc(alice, 'users/alice/checkIns/2026-04-11-AM'), ci));
  });
});

describe('activity entries', () => {
  beforeEach(async () => {
    const alice = env.authenticatedContext('alice').firestore();
    await setDoc(doc(alice, 'users/alice'), validProfile());
  });
  it('rejects unknown effectOnSymptoms', async () => {
    const db = env.authenticatedContext('alice').firestore();
    await assertFails(setDoc(doc(db, 'users/alice/activities/a1'), {
      timestamp: Timestamp.now(), activityType: 'screen_time', effectOnSymptoms: 'amazing',
    }));
  });
});
