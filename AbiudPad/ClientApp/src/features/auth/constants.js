/** Roles as the API names them. */
export const ROLES = { writer: "Writer", reader: "Reader" };

/** Membership tier ids (membership_tiers in the database). */
export const MEMBERSHIP = { basic: 1, premium: 2, premiumPlus: 3 };

const MEMBERSHIP_NAMES = {
  [MEMBERSHIP.basic]: "Básica",
  [MEMBERSHIP.premium]: "Premium",
  [MEMBERSHIP.premiumPlus]: "Premium+",
};

/** UI name of a membership tier. */
export const membershipName = (tier) =>
  MEMBERSHIP_NAMES[tier] ?? MEMBERSHIP_NAMES[MEMBERSHIP.basic];
