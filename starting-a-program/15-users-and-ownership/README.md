# 15. Users, groups and file ownership

A program may find every file it needs and still object to the user running
it. Package managers in particular expect to be root and to give files away.
This chapter separates the questions a program can ask about users from the
powers it needs, and prepares for the package installation in Chapter 16.

## How far to read

Sections 15.1 to 15.3 are the preparation for Chapter 16. Read Section 15.4 if
you have no root shell, and Section 15.5 if you need `sudo` or a program like
it.

## Contents

- [15.1 What a program can ask about its user](15.1-questions.md)
- [15.2 Names for numeric IDs](15.2-account-names.md)
- [15.3 Changing the owner of a file](15.3-changing-owners.md)
- [15.4 Recording owners without root](15.4-recorded-owners.md)
- [15.5 Programs that change their user](15.5-set-user-id.md)

Earlier guide: [Identity](../../_draft/methods/identity.md)

---

[Part III](../README.md) | [Book contents](../../README.md#contents)
