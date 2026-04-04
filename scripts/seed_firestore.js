const admin = require('firebase-admin');

// Initialize Firebase Admin SDK
// You need to download a service account key from Firebase Console
// and save it as service-account-key.json
try {
  const serviceAccount = require('./service-account-key.json');
  admin.initializeApp({
    credential: admin.credential.cert(serviceAccount),
  });
} catch (error) {
  console.error('Error loading service account key:');
  console.error('Please download service account key from Firebase Console and save it as service-account-key.json');
  console.error('Path: Firebase Console -> Project Settings -> Service Accounts -> Generate New Private Key');
  process.exit(1);
}

const db = admin.firestore();

async function seedData() {
  console.log('Starting to seed Firestore...');

  try {
    // Seed Quiz Questions
    console.log('Seeding Quiz Questions...');
    for (let level = 1; level <= 5; level++) {
      const questions = [
        {
          id: `q${level}_1`,
          text: 'What animal says "moo"?',
          options: ['Cat', 'Dog', 'Cow', 'Duck'],
          correct: 2,
          imageUrl: null,
          hint: 'It gives us milk',
        },
        {
          id: `q${level}_2`,
          text: 'What color is a banana?',
          options: ['Red', 'Blue', 'Yellow', 'Green'],
          correct: 2,
          imageUrl: null,
          hint: 'Monkeys love this fruit',
        },
        {
          id: `q${level}_3`,
          text: 'How many legs does a dog have?',
          options: ['Two', 'Four', 'Six', 'Eight'],
          correct: 1,
          imageUrl: null,
          hint: 'Dogs run fast!',
        },
        {
          id: `q${level}_4`,
          text: 'What is the shape of a ball?',
          options: ['Square', 'Triangle', 'Circle', 'Rectangle'],
          correct: 2,
          imageUrl: null,
          hint: 'You can roll it',
        },
        {
          id: `q${level}_5`,
          text: 'Which animal flies in the sky?',
          options: ['Fish', 'Bird', 'Dog', 'Cat'],
          correct: 1,
          imageUrl: null,
          hint: 'It has wings',
        },
      ];

      await db.collection('game_content').add({
        category: 'quiz',
        level: level,
        type: 'quiz',
        data: { questions },
        hints: 'Choose the correct answer',
        imageUrl: null,
        isActive: true,
        recommendedAge: 3 + level,
        difficulty: level <= 2 ? 'easy' : (level <= 4 ? 'medium' : 'hard'),
        tags: ['basics', 'animals', 'colors'],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }

    // Seed Drag & Drop Pairs
    console.log('Seeding Drag & Drop Pairs...');
    for (let level = 1; level <= 3; level++) {
      const pairs = [
        { id: 'd1', leftItem: 'Apple', rightTarget: 'Fruit' },
        { id: 'd2', leftItem: 'Car', rightTarget: 'Vehicle' },
        { id: 'd3', leftItem: 'Dog', rightTarget: 'Animal' },
        { id: 'd4', leftItem: 'Red', rightTarget: 'Color' },
        { id: 'd5', leftItem: 'Sun', rightTarget: 'Nature' },
        { id: 'd6', leftItem: 'Book', rightTarget: 'Object' },
      ];

      await db.collection('game_content').add({
        category: 'dragdrop',
        level: level,
        type: 'dragdrop',
        data: { pairs },
        hints: 'Match items to their category',
        imageUrl: null,
        isActive: true,
        recommendedAge: 3 + level,
        difficulty: level === 1 ? 'easy' : (level === 2 ? 'medium' : 'hard'),
        tags: ['matching', 'categories'],
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
        updatedAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }

    // Seed Stories
    console.log('Seeding Stories...');
    const stories = [
      {
        title: 'The Lost Kitten',
        content: '<p>Tommy the kitten was playing in the garden. He saw a butterfly and followed it. When he looked around, he didn\'t know where he was! "Meow, meow!" cried Tommy. A kind dog named Max heard Tommy crying. "Don\'t worry, I\'ll help you find your way home," said Max. Together they walked past the big oak tree, crossed the small bridge, and finally saw Tommy\'s house. "Thank you, Max!" said Tommy. And they became best friends forever.</p>',
        author: 'Admin',
        isPublic: true,
        difficulty: 'easy',
        imageUrls: [],
        vocabulary: ['kitten', 'butterfly', 'garden', 'bridge'],
        featured: true,
        reads: 0,
      },
      {
        title: 'The Brave Little Mouse',
        content: '<p>Once upon a time, there was a little mouse named Milo. Milo was very small, but he had a very big heart. One day, Milo heard a loud noise. It was the farmer\'s cat! All the other mice ran away, but Milo stood still. "Please don\'t hurt my friends," Milo said bravely. The cat was surprised. "You are very brave for such a little mouse," said the cat. And from that day on, the cat and the mice became friends.</p>',
        author: 'Admin',
        isPublic: true,
        difficulty: 'medium',
        imageUrls: [],
        vocabulary: ['mouse', 'brave', 'farmer', 'cat'],
        featured: true,
        reads: 0,
      },
      {
        title: 'The Magic Tree',
        content: '<p>In the middle of the forest, there stood a very old tree. It was not like other trees. This tree could talk! "Hello," said the tree to a little girl named Lily. Lily was amazed. "You can talk!" "Yes," said the tree. "I have been here for five hundred years. I have seen many things." Lily visited the tree every day. The tree told her stories about the forest and all its animals. They became the best of friends.</p>',
        author: 'Admin',
        isPublic: true,
        difficulty: 'easy',
        imageUrls: [],
        vocabulary: ['forest', 'tree', 'stories', 'animals'],
        featured: true,
        reads: 0,
      },
    ];

    for (const story of stories) {
      await db.collection('stories').add({
        ...story,
        createdAt: admin.firestore.FieldValue.serverTimestamp(),
      });
    }

    // Create default admin user
    console.log('Creating default admin user...');
    await db.collection('admins').add({
      email: 'admin@example.com',
      role: 'super_admin',
      name: 'Admin User',
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
      lastLogin: admin.firestore.FieldValue.serverTimestamp(),
    });

    // Set system settings
    console.log('Setting system settings...');
    await db.collection('system_settings').doc('daily_limit').set({
      value: 60,
      updatedBy: 'system',
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    await db.collection('system_settings').doc('maintenance_mode').set({
      value: false,
      updatedBy: 'system',
      updatedAt: admin.firestore.FieldValue.serverTimestamp(),
    });

    console.log('✅ Database seeded successfully!');
    console.log('\nDefault Admin Credentials:');
    console.log('Email: admin@example.com');
    console.log('Password: (Set in Firebase Authentication)');
    console.log('\nPlease create the admin user in Firebase Authentication Console:');
    console.log('Firebase Console -> Authentication -> Add User');

  } catch (error) {
    console.error('Error seeding database:', error);
    process.exit(1);
  }
}

seedData().then(() => {
  process.exit(0);
});
