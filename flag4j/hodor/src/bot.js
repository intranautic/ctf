const puppeteer = require('puppeteer');

const BASE_URL = 'http://localhost:3000';


async function startBot(adminPassword) {
    const browser = await puppeteer.launch({ headless: true, args: ['--no-sandbox'] });
    const page = await browser.newPage();

    await page.goto(BASE_URL + '/login', { waitUntil: 'networkidle0' });

    await page.type('#inputUsername', 'admin');
    await page.type('#inputPassword', adminPassword);

    await page.click('#loginBtn');
    await new Promise(r => setTimeout(r, 500));

    await page.goto(BASE_URL + '/files', { waitUntil: 'networkidle0' });
    await new Promise(r => setTimeout(r, 3000));

    await page.goto(BASE_URL + '/profile', { waitUntil: 'networkidle0' });
    await new Promise(r => setTimeout(r, 3000));

    await browser.close();
}

const password = process.argv[2];
startBot(password);