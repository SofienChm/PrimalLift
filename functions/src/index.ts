import { initializeApp } from "firebase-admin/app";
import { getAuth } from "firebase-admin/auth";
import { getFirestore } from "firebase-admin/firestore";
import { HttpsError, onCall } from "firebase-functions/v2/https";
import { isRecentSignIn, SignInToken } from "./recent_sign_in";

initializeApp();

/**
 * Deletes the caller's account: every document under `users/{uid}`, then the
 * auth user. Runs on the server so both go together even if the app is closed
 * half way. Storage is not used yet; delete the user's files here once it is.
 */
export const deleteAccount = onCall(async (request) => {
  const auth = request.auth;
  if (!auth) throw new HttpsError("unauthenticated", "Sign in first.");
  const token = auth.token as unknown as SignInToken;
  if (!isRecentSignIn(token, Math.floor(Date.now() / 1000))) {
    throw new HttpsError("failed-precondition", "requires-recent-login");
  }
  const db = getFirestore();
  await db.recursiveDelete(db.doc(`users/${auth.uid}`));
  await getAuth().deleteUser(auth.uid);
});
