# 9. Storage locations and persistence across updates

We have a tree that works today. Will it work tomorrow, after the phone
has restarted or we have installed a new version of the software?

This chapter looks at a tree over time. We consider where it can be
stored and who can use it there. We then divide its files into those we
can install again and those we must keep, and test the division by
replacing everything in the first group. The last section runs a script
that we did not write and finds the limit of the methods used so far.

Sections 9.3, 9.5 and 9.6 are exercises for an ADB shell. They continue
from the trees built in Chapters 6 to 8. If you have not built them, a
[script](../README.md#starting-at-chapter-9) will prepare all three. The
[Galaxy S21 FE record](../../appendices/rebuild-tree.md) gives the
results. Sections 9.1, 9.2 and 9.4 have yet to be written.

## Contents

- [9.1 Storage available to apps, the ADB shell and root](9.1-storage-locations.md)
- [9.2 Ownership, access and execution at the chosen location](9.2-ownership.md)
- [9.3 Separating installed files from configuration and state](9.3-persistent-state.md)
- [9.4 What survives a reboot, an app update or a system update](9.4-updates.md)
- [9.5 Rebuilding the tree and resuming a report](9.5-recovery.md)
- [9.6 A program that calls another by its absolute name](9.6-absolute-names.md)

[Earlier guide](../../_draft/tree/durability.md)

---

[Part II](../README.md) | [Book contents](../../README.md#contents)
