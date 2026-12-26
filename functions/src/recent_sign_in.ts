/** How long a sign-in counts as recent for deleting the account. */
export const RECENT_SIGN_IN_SECONDS = 5 * 60;

/** The parts of a Firebase ID token the deletion check needs. */
export interface SignInToken {
  auth_time: number;
  firebase: { sign_in_provider: string };
}

/**
 * Account users must have confirmed their password a few minutes ago (Apple
 * and CLAUDE.md: re-authentication before deletion). A guest has no password
 * and nothing in the cloud, so it never needs to.
 */
export function isRecentSignIn(token: SignInToken, nowSeconds: number): boolean {
  if (token.firebase.sign_in_provider === "anonymous") return true;
  return nowSeconds - token.auth_time <= RECENT_SIGN_IN_SECONDS;
}
