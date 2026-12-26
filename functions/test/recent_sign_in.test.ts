import { strict as assert } from "node:assert";
import { test } from "node:test";
import { isRecentSignIn, RECENT_SIGN_IN_SECONDS } from "../src/recent_sign_in";

const now = 1_800_000_000;
const token = (provider: string, signedInAgo: number) => ({
  auth_time: now - signedInAgo,
  firebase: { sign_in_provider: provider },
});

test("a password confirmed just now is recent", () => {
  assert.equal(isRecentSignIn(token("password", 10), now), true);
});

test("the limit itself still counts as recent", () => {
  assert.equal(
    isRecentSignIn(token("password", RECENT_SIGN_IN_SECONDS), now),
    true,
  );
});

test("an old sign-in must be confirmed again", () => {
  assert.equal(
    isRecentSignIn(token("password", RECENT_SIGN_IN_SECONDS + 1), now),
    false,
  );
});

test("a guest never needs to confirm", () => {
  assert.equal(isRecentSignIn(token("anonymous", 86_400), now), true);
});
