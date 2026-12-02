import { spawnSync } from 'node:child_process';

let failed = false;

for (const args of [['diff', '--check'], ['diff', '--cached', '--check']]) {
    const result = spawnSync('git', args, { stdio: 'inherit' });
    if (result.error) {
        console.error(`Could not run git ${args.join(' ')}: ${result.error.message}`);
        process.exit(1);
    }
    if (result.status !== 0) {
        failed = true;
    }
}

process.exitCode = failed ? 1 : 0;
