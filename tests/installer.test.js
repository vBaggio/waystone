// Runs the installer against fake "claude" and "agy" commands. Nothing is installed.
import test from 'node:test';
import assert from 'node:assert/strict';
import { spawnSync } from 'node:child_process';
import { chmodSync, existsSync, mkdtempSync, readFileSync, writeFileSync } from 'node:fs';
import { tmpdir } from 'node:os';
import { join } from 'node:path';

const script = new URL('../bin/waystone.js', import.meta.url).pathname;

function run(bins, args, failOn = 'nothing') {
  const dir = mkdtempSync(join(tmpdir(), 'waystone-'));
  const log = join(dir, 'log');
  for (const b of bins) {
    const body = `#!/bin/sh\n[ "$1" = --version ] && exit 0\necho "${b} $*" >> "${log}"\ncase "$*" in *"${failOn}"*) exit 1;; esac\n`;
    writeFileSync(join(dir, b), body);
    chmodSync(join(dir, b), 0o755);
  }
  const r = spawnSync(process.execPath, [script, ...args], { env: { PATH: dir }, encoding: 'utf8' });
  return { code: r.status, err: r.stderr, calls: existsSync(log) ? readFileSync(log, 'utf8').trim().split('\n') : [] };
}

test('installs in the only tool found', () => {
  const r = run(['agy'], []);
  assert.equal(r.code, 0);
  assert.deepEqual(r.calls, ['agy plugin install https://github.com/vbaggio/waystone']);
});

test('claude adds the marketplace, installs and updates', () => {
  const r = run(['claude'], ['claude']);
  assert.equal(r.code, 0);
  assert.equal(r.calls.length, 4);
  assert.equal(r.calls[2], 'claude plugin install waystone@waystone');
});

test('with two tools and no terminal, asks for the name instead of guessing', () => {
  const r = run(['claude', 'agy'], []);
  assert.equal(r.code, 1);
  assert.deepEqual(r.calls, []);
});

test('uninstalls from both', () => {
  const r = run(['claude', 'agy'], ['uninstall', 'claude', 'antigravity']);
  assert.equal(r.code, 0);
  assert.deepEqual(r.calls, ['claude plugin uninstall waystone@waystone', 'agy plugin uninstall waystone']);
});

test('stops at the first failure and reports it', () => {
  const r = run(['claude'], ['claude'], 'marketplace add');
  assert.equal(r.code, 1);
  assert.equal(r.calls.length, 1);
});

test('explains a missing tool and an unknown option', () => {
  assert.match(run([], []).err, /No supported tool found/);
  assert.match(run(['agy'], ['claude']).err, /was not found/);
  assert.match(run(['agy'], ['cursor']).err, /Unknown option/);
});
