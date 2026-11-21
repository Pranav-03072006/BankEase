const mysql = require('mysql2/promise');
require('dotenv').config();

// Determine whether MySQL environment variables are configured
const isMysqlConfigured = !!(
  process.env.MYSQLHOST ||
  process.env.MYSQL_URL ||
  process.env.DATABASE_URL
);

let pool = null;

if (isMysqlConfigured) {
  try {
    pool = mysql.createPool({
      host: process.env.MYSQLHOST || 'localhost',
      port: parseInt(process.env.MYSQLPORT || '3306', 10),
      database: process.env.MYSQLDATABASE || 'mysql',
      user: process.env.MYSQLUSER || 'root',
      password: process.env.MYSQLPASSWORD || 'root',
      waitForConnections: true,
      connectionLimit: 10,
      queueLimit: 0,
      ssl: process.env.MYSQL_SSL === 'true' ? { rejectUnauthorized: false } : undefined
    });
    console.log('[DB] Configured MySQL connection pool.');
  } catch (err) {
    console.error('[DB] Failed to create MySQL pool, falling back to local memory store:', err.message);
    pool = null;
  }
}

// In-Memory fallback store for zero-config Vercel previews and local testing
const inMemoryStore = {
  custsignup: [
    {
      name: 'Demo Client',
      mailId: 'client@bankease.com',
      contact: '9876543210',
      dOB: '2000-01-01',
      gender: 'Male',
      custId: 'client1',
      password: 'password123',
      address: '123 Main Street',
      city: 'Indore'
    }
  ],
  authtable: [
    { id: 'admin', password: 'admin123' }
  ],
  custamtwith: [
    {
      custId: 'client1',
      custName: 'Demo Client',
      custcontact: '9876543210',
      custamount: '5000',
      custmethod: 'Cash Deposit',
      custaddress: '123 Main Street',
      custpassword: 'password123'
    }
  ],
  custcomplain: [],
  custcomplain1: [
    {
      custname: 'Demo Client',
      custcontact: '9876543210',
      complain: 'ATM card dispatch enquiry',
      dateofcomplain: 'Saturday, November 21, 2026',
      status: 'Under Work'
    }
  ],
  custfeedback: [
    {
      name: 'Demo Client',
      email: 'client@bankease.com',
      contact: '9876543210',
      feedback: 'Excellent doorstep banking service!'
    }
  ],
  armysignup: []
};

/**
 * Execute query against MySQL or fallback to in-memory store
 */
async function query(sql, params = []) {
  if (pool) {
    try {
      const [rows] = await pool.query(sql, params);
      return rows;
    } catch (err) {
      console.warn('[DB] MySQL query failed, using in-memory store:', err.message);
    }
  }

  // Fallback memory implementation
  const cleanSql = sql.trim().toLowerCase();

  // 1. SELECT * FROM custsignup WHERE custId=? AND password=?
  if (cleanSql.includes('from custsignup') && cleanSql.includes('where custid=? and password=?')) {
    const [cid, pass] = params;
    return inMemoryStore.custsignup.filter(c => c.custId === cid && c.password === pass);
  }

  // 2. INSERT INTO custsignup VALUES(?,?,?,?,?,?,?,?,?)
  if (cleanSql.includes('insert into custsignup')) {
    const [name, mailId, contact, dOB, gender, custId, password, address, city] = params;
    inMemoryStore.custsignup.push({
      name, mailId, contact, dOB, gender, custId, password, address, city
    });
    return { affectedRows: 1 };
  }

  // 3. UPDATE custsignup SET password=? WHERE custId=?
  if (cleanSql.includes('update custsignup') && cleanSql.includes('set password=? where custid=?')) {
    const [newPass, cid] = params;
    let updated = 0;
    for (const c of inMemoryStore.custsignup) {
      if (c.custId === cid) {
        c.password = newPass;
        updated++;
      }
    }
    return { affectedRows: updated };
  }

  // 4. DELETE FROM custsignup WHERE custId=? AND password=?
  if (cleanSql.includes('delete from custsignup') && cleanSql.includes('where custid=? and password=?')) {
    const [cid, pass] = params;
    const initialLen = inMemoryStore.custsignup.length;
    inMemoryStore.custsignup = inMemoryStore.custsignup.filter(
      c => !(c.custId === cid && c.password === pass)
    );
    return { affectedRows: initialLen - inMemoryStore.custsignup.length };
  }

  // 5. SELECT * FROM custsignup
  if (cleanSql.includes('select * from custsignup')) {
    return [...inMemoryStore.custsignup];
  }

  // 6. SELECT * FROM authtable WHERE id=? AND password=?
  if (cleanSql.includes('from authtable') && cleanSql.includes('where id=? and password=?')) {
    const [id, pass] = params;
    return inMemoryStore.authtable.filter(a => a.id === id && a.password === pass);
  }

  // 7. UPDATE authtable SET password=? WHERE id=?
  if (cleanSql.includes('update authtable') && cleanSql.includes('set password=? where id=?')) {
    const [newPass, id] = params;
    let updated = 0;
    for (const a of inMemoryStore.authtable) {
      if (a.id === id) {
        a.password = newPass;
        updated++;
      }
    }
    return { affectedRows: updated };
  }

  // 8. INSERT INTO custamtwith VALUES(?,?,?,?,?,?,?)
  if (cleanSql.includes('insert into custamtwith')) {
    const [custId, custName, custcontact, custamount, custmethod, custaddress, custpassword] = params;
    inMemoryStore.custamtwith.push({
      custId, custName, custcontact, custamount, custmethod, custaddress, custpassword
    });
    return { affectedRows: 1 };
  }

  // 9. SELECT * FROM custamtwith
  if (cleanSql.includes('select * from custamtwith')) {
    return [...inMemoryStore.custamtwith];
  }

  // 10. INSERT INTO custcomplain VALUES(?,?,?,?)
  if (cleanSql.includes('insert into custcomplain values')) {
    const [name, email, contact, complain] = params;
    inMemoryStore.custcomplain.push({ name, email, contact, complain });
    return { affectedRows: 1 };
  }

  // 11. SELECT * FROM custcomplain
  if (cleanSql.includes('select * from custcomplain') && !cleanSql.includes('custcomplain1')) {
    return [...inMemoryStore.custcomplain];
  }

  // 12. INSERT INTO custcomplain1
  if (cleanSql.includes('insert into custcomplain1')) {
    const [custname, custcontact, complain, dateofcomplain, status] = params;
    inMemoryStore.custcomplain1.push({
      custname, custcontact, complain, dateofcomplain, status: status || 'Under Work'
    });
    return { affectedRows: 1 };
  }

  // 13. SELECT * FROM custcomplain1
  if (cleanSql.includes('select * from custcomplain1')) {
    return [...inMemoryStore.custcomplain1];
  }

  // 14. INSERT INTO custfeedback
  if (cleanSql.includes('insert into custfeedback')) {
    const [name, email, contact, feedback] = params;
    inMemoryStore.custfeedback.push({ name, email, contact, feedback });
    return { affectedRows: 1 };
  }

  // 15. SELECT * FROM custfeedback
  if (cleanSql.includes('select * from custfeedback')) {
    return [...inMemoryStore.custfeedback];
  }

  // 16. INSERT INTO armysignup
  if (cleanSql.includes('insert into armysignup')) {
    const [name, mailId, contact, dOB, gender, armyrank, address, city] = params;
    inMemoryStore.armysignup.push({
      name, mailId, contact, dOB, gender, armyrank, address, city
    });
    return { affectedRows: 1 };
  }

  // 17. SELECT * FROM armysignup
  if (cleanSql.includes('select * from armysignup')) {
    return [...inMemoryStore.armysignup];
  }

  return [];
}

module.exports = {
  query,
  isMysqlConfigured
};
