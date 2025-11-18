import bcrypt from 'bcryptjs';

const password = process.argv[2] || 'admin123';

const hash = bcrypt.hashSync(password, 10);

console.log('\n=================================');
console.log('Password Hash Generator');
console.log('=================================');
console.log(`\nPassword: ${password}`);
console.log(`\nHash: ${hash}`);
console.log('\nCopia este hash y úsalo en el schema.sql');
console.log('=================================\n');
