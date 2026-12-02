const express = require('express');
const session = require('express-session');
const cookieParser = require('cookie-parser');
const path = require('path');
const fs = require('fs');
const db = require('./lib/db');

const app = express();
const PORT = process.env.PORT || 3000;

// View engine setup
app.set('views', path.join(__dirname, 'views'));
app.set('view engine', 'ejs');

// Middlewares
app.use(express.urlencoded({ extended: true }));
app.use(express.json());
app.use(cookieParser());
app.use(session({
  secret: process.env.SESSION_SECRET || 'bankease_secret_key_2026',
  resave: false,
  saveUninitialized: false,
  cookie: { maxAge: 24 * 60 * 60 * 1000 }
}));

// Explicit PWA routes with strict headers (before express.static so headers always apply)
const manifestHandler = (req, res) => {
  res.setHeader('Content-Type', 'application/manifest+json; charset=utf-8');
  res.setHeader('Cache-Control', 'public, max-age=3600');
  res.sendFile(path.join(__dirname, 'public', 'manifest.webmanifest'));
};
app.get('/manifest.webmanifest', manifestHandler);
app.get('/manifest.json', manifestHandler);

app.get('/sw.js', (req, res) => {
  res.setHeader('Content-Type', 'application/javascript; charset=utf-8');
  res.setHeader('Cache-Control', 'no-cache, no-store, must-revalidate');
  res.setHeader('Service-Worker-Allowed', '/');
  res.sendFile(path.join(__dirname, 'public', 'sw.js'));
});

app.get('/pwa-install.js', (req, res) => {
  res.setHeader('Content-Type', 'application/javascript; charset=utf-8');
  res.setHeader('Cache-Control', 'public, max-age=3600');
  res.sendFile(path.join(__dirname, 'public', 'pwa-install.js'));
});

const offlineHandler = (req, res) => res.render('offline');
app.get('/offline', offlineHandler);
app.get('/offline.html', offlineHandler);

// Static files (Public PWA assets & Images from web/images)
app.use(express.static(path.join(__dirname, 'public')));
app.use('/images', express.static(path.join(__dirname, 'web', 'images')));

// Image alias handler: if a .png is requested that exists as .jpeg (e.g. s1.png -> s1.jpeg)
app.get('/images/:file', (req, res, next) => {
  const fileName = req.params.file;
  if (fileName.endsWith('.png')) {
    const base = fileName.slice(0, -4);
    const jpegPath = path.join(__dirname, 'web', 'images', `${base}.jpeg`);
    if (fs.existsSync(jpegPath)) {
      return res.sendFile(jpegPath);
    }
  }
  next();
});

// Helper for auth protection
function requireClientAuth(req, res, next) {
  if (!req.session || !req.session.CALL) {
    return res.redirect('/login.jsp');
  }
  next();
}

// --------------------------------------------------------------------------
// Public Pages
// --------------------------------------------------------------------------
const homeHandler = (req, res) => res.render('home');
app.get('/', homeHandler);
app.get('/home', homeHandler);
app.get('/home.jsp', homeHandler);
app.get('/index.html', homeHandler);

const aboutHandler = (req, res) => res.render('about');
app.get('/about', aboutHandler);
app.get('/about.jsp', aboutHandler);

const servicesHandler = (req, res) => res.render('services');
app.get('/services', servicesHandler);
app.get('/services.jsp', servicesHandler);

const contactHandler = (req, res) => res.render('contact');
app.get('/contact', contactHandler);
app.get('/contact.jsp', contactHandler);

const handleContactSubmit = async (req, res) => {
  const { fnm, mail, cont, enq } = req.body;
  const name1 = fnm || req.query.fnm || '';
  const email = mail || req.query.mail || '';
  const contact = cont || req.query.cont || '';
  const complain = enq || req.query.enq || '';

  try {
    await db.query('insert into custcomplain values(?,?,?,?)', [name1, email, contact, complain]);
  } catch (err) {
    console.error('Contact error:', err);
  }
  res.redirect('/contact.jsp');
};
app.post('/contact', handleContactSubmit);
app.post('/contactcode.jsp', handleContactSubmit);
app.get('/contactcode.jsp', handleContactSubmit);

const feedbackHandler = (req, res) => res.render('feedback');
app.get('/feedback', feedbackHandler);
app.get('/feedback.jsp', feedbackHandler);

const handleFeedbackSubmit = async (req, res) => {
  const { fnm1, mail1, cont1, comp1 } = req.body;
  const name = fnm1 || req.query.fnm1 || '';
  const email = mail1 || req.query.mail1 || '';
  const contact = cont1 || req.query.cont1 || '';
  const feedback = comp1 || req.query.comp1 || '';

  try {
    await db.query('insert into custfeedback values(?,?,?,?)', [name, email, contact, feedback]);
  } catch (err) {
    console.error('Feedback error:', err);
  }
  res.redirect('/feedback.jsp');
};
app.post('/feedback', handleFeedbackSubmit);
app.post('/feedbackcode.jsp', handleFeedbackSubmit);
app.get('/feedbackcode.jsp', handleFeedbackSubmit);

const jobHandler = (req, res) => res.render('job');
app.get('/job', jobHandler);
app.get('/job.jsp', jobHandler);
app.get('/job_dashboard.jsp', jobHandler);

const handleJobSubmit = async (req, res) => {
  const { fnm, mail, cont, dob, gen, ran, add, city } = req.body;
  const name = fnm || req.query.fnm || '';
  const mailId = mail || req.query.mail || '';
  const contact = cont || req.query.cont || '';
  const dOB = dob || req.query.dob || '';
  const gender = gen || req.query.gen || '';
  const armyrank = ran || req.query.ran || '';
  const address = add || req.query.add || '';
  const userCity = city || req.query.city || '';

  try {
    await db.query('insert into armysignup values(?,?,?,?,?,?,?,?)', [
      name, mailId, contact, dOB, gender, armyrank, address, userCity
    ]);
  } catch (err) {
    console.error('Job error:', err);
  }
  res.redirect('/job.jsp');
};
app.post('/job', handleJobSubmit);
app.post('/jobcode.jsp', handleJobSubmit);
app.get('/jobcode.jsp', handleJobSubmit);

// --------------------------------------------------------------------------
// User Registration & Authentication
// --------------------------------------------------------------------------
const signupHandler = (req, res) => res.render('signup');
app.get('/signup', signupHandler);
app.get('/signup.jsp', signupHandler);

const handleSignupSubmit = async (req, res) => {
  const { fnm, mail, cont, dob, gen, id, pass, add, city } = req.body;
  const name1 = fnm || req.query.fnm || '';
  const mailId = mail || req.query.mail || '';
  const contact = cont || req.query.cont || '';
  const dOB = dob || req.query.dob || '';
  const gender = gen || req.query.gen || '';
  const custId = id || req.query.id || '';
  const password = pass || req.query.pass || '';
  const address = add || req.query.add || '';
  const userCity = city || req.query.city || '';

  try {
    await db.query('insert into custsignup values(?,?,?,?,?,?,?,?,?)', [
      name1, mailId, contact, dOB, gender, custId, password, address, userCity
    ]);
    res.redirect('/login.jsp');
  } catch (err) {
    console.error('Signup error:', err);
    res.redirect('/signup.jsp');
  }
};
app.post('/signup', handleSignupSubmit);
app.post('/signupcode.jsp', handleSignupSubmit);
app.get('/signupcode.jsp', handleSignupSubmit);

const loginGetHandler = (req, res) => {
  const savedId = req.cookies['Bankease_1'] || '';
  res.render('login', { savedId, error: false });
};
app.get('/login', loginGetHandler);
app.get('/login.jsp', loginGetHandler);

const handleLoginSubmit = async (req, res) => {
  const custid = req.body.cid || req.body.custid || req.query.cid || '';
  const password = req.body.pass || req.query.pass || '';

  try {
    const rows = await db.query(
      'select * from custsignup where custId=? and password=?',
      [custid, password]
    );

    if (rows && rows.length > 0) {
      res.cookie('Bankease_1', custid, { maxAge: 100000000 });
      req.session.CALL = custid;
      return res.redirect('/client_dashboard.jsp');
    }
  } catch (err) {
    console.error('Login error:', err);
  }

  res.render('login', { savedId: custid, error: true });
};
app.post('/login', handleLoginSubmit);
app.post('/login.jsp', handleLoginSubmit);
app.post('/logincode.jsp', handleLoginSubmit);
app.get('/logincode.jsp', handleLoginSubmit);

// --------------------------------------------------------------------------
// Client Authenticated Routes
// --------------------------------------------------------------------------
app.get('/client_dashboard', requireClientAuth, (req, res) => {
  res.render('client_dashboard', { user: req.session.CALL });
});
app.get('/client_dashboard.jsp', requireClientAuth, (req, res) => {
  res.render('client_dashboard', { user: req.session.CALL });
});

app.get('/account', requireClientAuth, (req, res) => {
  res.render('account', { user: req.session.CALL });
});
app.get('/account.jsp', requireClientAuth, (req, res) => {
  res.render('account', { user: req.session.CALL });
});

app.post('/account.jsp', requireClientAuth, async (req, res) => {
  const { cid, fNm, cont, amt, met, add, pass } = req.body;
  try {
    await db.query('insert into custamtwith values(?,?,?,?,?,?,?)', [
      cid, fNm, cont, amt, met, add, pass
    ]);
  } catch (err) {
    console.error('Account deposit/withdrawal error:', err);
  }
  res.redirect('/account.jsp');
});

app.get('/complain', requireClientAuth, (req, res) => {
  res.render('complain', { user: req.session.CALL });
});
app.get('/complain.jsp', requireClientAuth, (req, res) => {
  res.render('complain', { user: req.session.CALL });
});

app.post('/complain.jsp', requireClientAuth, async (req, res) => {
  const { fNm, cont, comp } = req.body;
  const dateValue = new Date().toLocaleDateString('en-US', {
    weekday: 'long', year: 'numeric', month: 'long', day: 'numeric'
  });
  try {
    await db.query(
      'insert into custcomplain1(custname,custcontact,complain,dateofcomplain,status) values(?,?,?,?,?)',
      [fNm, cont, comp, dateValue, 'Under Work']
    );
  } catch (err) {
    console.error('Complain error:', err);
  }
  res.redirect('/complain.jsp');
});

app.get('/passwordchange', requireClientAuth, (req, res) => {
  res.render('passwordchange', { user: req.session.CALL });
});
app.get('/passwordchange.jsp', requireClientAuth, (req, res) => {
  res.render('passwordchange', { user: req.session.CALL });
});

app.post('/passwordchange.jsp', requireClientAuth, async (req, res) => {
  const { pid, opass, npass, cpass } = req.body;

  try {
    const rows = await db.query(
      'select * from custsignup where custId=? and password=?',
      [pid, opass]
    );

    if (rows && rows.length > 0) {
      if (npass === cpass) {
        await db.query('update custsignup set password=? where custId=?', [npass, pid]);
        return res.redirect('/login.jsp');
      } else {
        return res.render('passwordchange', { user: req.session.CALL, error: 1 });
      }
    } else {
      return res.render('passwordchange', { user: req.session.CALL, error: 2 });
    }
  } catch (err) {
    console.error('Password change error:', err);
    res.render('passwordchange', { user: req.session.CALL, error: 2 });
  }
});

app.get('/deleteacc', requireClientAuth, (req, res) => {
  res.render('deleteacc', { user: req.session.CALL, error: false });
});
app.get('/deleteacc.jsp', requireClientAuth, (req, res) => {
  res.render('deleteacc', { user: req.session.CALL, error: false });
});

app.post('/deleteacc.jsp', requireClientAuth, async (req, res) => {
  const { cid, pass } = req.body;

  try {
    const rows = await db.query(
      'select * from custsignup where custId=? and password=?',
      [cid, pass]
    );

    if (rows && rows.length > 0) {
      await db.query('delete from custsignup where custId=? and password=?', [cid, pass]);
      req.session.destroy(() => {
        res.redirect('/login.jsp');
      });
      return;
    }
  } catch (err) {
    console.error('Delete account error:', err);
  }

  res.render('deleteacc', { user: req.session.CALL, error: true });
});

const destroySessionHandler = (req, res) => {
  req.session.destroy(() => {
    res.redirect('/home.jsp');
  });
};
app.get('/destroysession', destroySessionHandler);
app.get('/destroysession.jsp', destroySessionHandler);

// --------------------------------------------------------------------------
// Staff / Admin Authentication & Views
// --------------------------------------------------------------------------
const authGetHandler = (req, res) => res.render('auth', { error: false });
app.get('/auth', authGetHandler);
app.get('/auth.jsp', authGetHandler);

const handleAuthSubmit = async (req, res) => {
  const adminId = req.body.adid || req.query.adid || '';
  const password = req.body.pass || req.query.pass || '';

  try {
    const rows = await db.query(
      'select * from authtable where id=? and password=?',
      [adminId, password]
    );

    if (rows && rows.length > 0) {
      req.session.ADMIN = true;
      return res.redirect('/auth_dashboard.jsp');
    }
  } catch (err) {
    console.error('Auth error:', err);
  }

  res.render('auth', { error: true });
};
app.post('/auth', handleAuthSubmit);
app.post('/auth.jsp', handleAuthSubmit);
app.post('/authcode.jsp', handleAuthSubmit);
app.get('/authcode.jsp', handleAuthSubmit);

const authDashboardHandler = (req, res) => res.render('auth_dashboard');
app.get('/auth_dashboard', authDashboardHandler);
app.get('/auth_dashboard.jsp', authDashboardHandler);

const settingsGetHandler = (req, res) => res.render('settings', { error: false });
app.get('/settings', settingsGetHandler);
app.get('/settings.jsp', settingsGetHandler);

app.post('/settings.jsp', async (req, res) => {
  const { pid, opass, npass, cpass } = req.body;
  try {
    const rows = await db.query('select * from authtable where id=? and password=?', [pid, opass]);
    if (rows && rows.length > 0) {
      if (npass === cpass) {
        await db.query('update authtable set password=? where id=?', [npass, pid]);
        return res.redirect('/auth.jsp');
      } else {
        return res.render('settings', { error: 1 });
      }
    } else {
      return res.render('settings', { error: 2 });
    }
  } catch (err) {
    console.error('Admin settings error:', err);
    res.render('settings', { error: 2 });
  }
});

app.get('/authpasswordchange.jsp', (req, res) => res.render('authpasswordchange', { error: null }));
app.post('/authpasswordchange.jsp', async (req, res) => {
  const { pid, opass, npass, cpass } = req.body;
  try {
    const rows = await db.query('select * from authtable where id=? and password=?', [pid, opass]);
    if (rows && rows.length > 0) {
      if (npass === cpass) {
        await db.query('update authtable set password=? where id=?', [npass, pid]);
        return res.redirect('/auth_dashboard.jsp');
      } else {
        return res.render('authpasswordchange', { error: 'New password and confirm password do not match' });
      }
    } else {
      return res.render('authpasswordchange', { error: 'Invalid ID/Password' });
    }
  } catch (err) {
    console.error('Admin password change error:', err);
    res.render('authpasswordchange', { error: 'An error occurred' });
  }
});

// Admin tables
app.get('/viewclients', async (req, res) => {
  const rows = await db.query('select * from custsignup');
  res.render('viewclients', { rows: rows || [] });
});
app.get('/viewclients.jsp', async (req, res) => {
  const rows = await db.query('select * from custsignup');
  res.render('viewclients', { rows: rows || [] });
});

app.get('/viewrequests', async (req, res) => {
  const rows = await db.query('select * from custamtwith');
  res.render('viewrequests', { rows: rows || [] });
});
app.get('/viewrequests.jsp', async (req, res) => {
  const rows = await db.query('select * from custamtwith');
  res.render('viewrequests', { rows: rows || [] });
});

app.get('/viewcomplains', async (req, res) => {
  const rows = await db.query('select * from custcomplain1');
  res.render('viewcomplains', { rows: rows || [] });
});
app.get('/viewcomplains.jsp', async (req, res) => {
  const rows = await db.query('select * from custcomplain1');
  res.render('viewcomplains', { rows: rows || [] });
});

app.get('/viewfeedback', async (req, res) => {
  const rows = await db.query('select * from custfeedback');
  res.render('viewfeedback', { rows: rows || [] });
});
app.get('/viewfeedback.jsp', async (req, res) => {
  const rows = await db.query('select * from custfeedback');
  res.render('viewfeedback', { rows: rows || [] });
});

app.get('/viewjobs', async (req, res) => {
  const rows = await db.query('select * from armysignup');
  res.render('viewjobs', { rows: rows || [] });
});
app.get('/viewjobs.jsp', async (req, res) => {
  const rows = await db.query('select * from armysignup');
  res.render('viewjobs', { rows: rows || [] });
});

// Export app for Vercel Serverless Function and start for local dev
if (process.env.NODE_ENV !== 'production' && !process.env.VERCEL) {
  app.listen(PORT, () => {
    console.log(`[BankEase] Server running locally at http://localhost:${PORT}`);
  });
}

module.exports = app;
