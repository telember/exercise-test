import http from 'http';

function testEndpoint(path, expectedStatus) {
  return new Promise((resolve, reject) => {
    const options = {
      host: process.env.TEST_HOST || '127.0.0.1',
      port: process.env.TEST_PORT || 8080,
      path: path,
      method: 'GET',
      timeout: 5000
    };

    const req = http.request(options, (res) => {
      let data = '';
      res.on('data', (chunk) => {
        data += chunk;
      });
      res.on('end', () => {
        if (res.statusCode === expectedStatus) {
          console.log(`✓ ${path} - Status: ${res.statusCode}`);
          try {
            const json = JSON.parse(data);
            console.log(`  Response: ${JSON.stringify(json)}`);
          } catch (e) {
            console.log(`  Response: ${data}`);
          }
          resolve();
        } else {
          reject(new Error(`${path} returned ${res.statusCode}, expected ${expectedStatus}`));
        }
      });
    });

    req.on('error', (err) => {
      reject(err);
    });

    req.on('timeout', () => {
      req.destroy();
      reject(new Error(`${path} request timeout`));
    });

    req.end();
  });
}

async function runTests() {
  console.log('Running integration tests...\n');

  try {
    await testEndpoint('/', 200);
    await testEndpoint('/health', 200);
    await testEndpoint('/ready', 200);
    await testEndpoint('/metrics', 200);
    await testEndpoint('/nonexistent', 404);

    console.log('\n✓ All tests passed!');
    process.exit(0);
  } catch (error) {
    console.error(`\n✗ Test failed: ${error.message}`);
    process.exit(1);
  }
}

runTests();
