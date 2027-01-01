#!/usr/bin/env node
// Installs Waystone through each tool's own plugin manager, so updating and uninstalling stay with the tool.
import { spawnSync } from 'node:child_process';
import { createInterface } from 'node:readline/promises';

const REPO = 'vbaggio/waystone';
const TOOLS = {
  claude: {
    name: 'Claude Code',
    bin: 'claude',
    get: 'https://code.claude.com/docs/en/overview',
    // Running these again updates an existing install.
    install: [
      ['plugin', 'marketplace', 'add', REPO],
      ['plugin', 'marketplace', 'update', 'waystone'],
      ['plugin', 'install', 'waystone@waystone'],
      ['plugin', 'update', 'waystone@waystone'],
    ],
    uninstall: [['plugin', 'uninstall', 'waystone@waystone']],
    next: '/waystone:setup',
  },
  antigravity: {
    name: 'Antigravity',
    bin: 'agy',
    get: 'https://antigravity.google/docs/cli/install',
    install: [['plugin', 'install', `https://github.com/${REPO}`]],
    uninstall: [['plugin', 'uninstall', 'waystone']],
    next: '/setup',
  },
};

const HELP = `Usage: npx vbaggio/waystone [install | uninstall] [claude] [antigravity]

With no tool, uses the ones found on this machine and asks if there is more than one.
Running install again updates Waystone.`;

const shell = process.platform === 'win32';
const has = (bin) => spawnSync(bin, ['--version'], { stdio: 'ignore', shell }).status === 0;

async function choose(found) {
  if (found.length < 2) return found;
  if (!process.stdin.isTTY) return null;
  const rl = createInterface({ input: process.stdin, output: process.stdout });
  found.forEach((t, i) => console.log(`  ${i + 1}. ${TOOLS[t].name}`));
  const answer = (await rl.question(`Which one? (1-${found.length}, Enter for all) `)).trim();
  rl.close();
  if (!answer) return found;
  return found[Number(answer) - 1] ? [found[Number(answer) - 1]] : null;
}

const args = process.argv.slice(2);
if (args.includes('--help') || args.includes('-h')) {
  console.log(HELP);
  process.exit(0);
}
const action = ['install', 'uninstall'].includes(args[0]) ? args.shift() : 'install';
const unknown = args.filter((a) => !Object.hasOwn(TOOLS, a));
if (unknown.length) {
  console.error(`Unknown option: ${unknown.join(', ')}\n\n${HELP}`);
  process.exit(1);
}

let targets = [...new Set(args)];
if (!targets.length) {
  const found = Object.keys(TOOLS).filter((t) => has(TOOLS[t].bin));
  if (!found.length) {
    console.error('No supported tool found. Install one of these first:');
    for (const t of Object.values(TOOLS)) console.error(`  ${t.name}: ${t.get}`);
    process.exit(1);
  }
  targets = await choose(found);
  if (!targets) {
    console.error(`Say which tool to use, such as: npx ${REPO} ${action} ${found[0]}`);
    process.exit(1);
  }
}

let failed = false;
for (const t of targets) {
  const tool = TOOLS[t];
  if (!has(tool.bin)) {
    console.error(`${tool.name}: the "${tool.bin}" command was not found. Get it at ${tool.get}`);
    failed = true;
    continue;
  }
  const ok = tool[action].every((cmd) => {
    console.log(`\n$ ${tool.bin} ${cmd.join(' ')}`);
    return spawnSync(tool.bin, cmd, { stdio: 'inherit', shell }).status === 0;
  });
  if (!ok) {
    console.error(`\n${tool.name}: ${action} failed. The message is above.`);
    failed = true;
  } else if (action === 'install') {
    console.log(`\n${tool.name}: done. Open a new session in your project and run ${tool.next}.`);
  } else {
    console.log(`\n${tool.name}: removed. The files in your projects stay.`);
  }
}
process.exit(failed ? 1 : 0);
