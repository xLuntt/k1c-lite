# 0007 — Filament consumption deducted from the printer's job history, spools kept on the phone

Status: accepted (2026-11-12, tickets v2/06, v2/12, v2/17)

Spools (material, colour, capacity, grams left, price) live only on the phone. Consumption is not measured by the
app: on opening and at the end of each print, every job the printer recorded since a per-printer marker is deducted
from the spool in use (`filament_used`, purge included, also for cancelled jobs), so prints run while the app was
closed still count. The marker is the end time of the last finished job and is never taken from a running job (its
end time is -1, which the history API rejects); a stored invalid marker restarts counting from now, without
re-deducting the past. A job running when the spool is switched goes wholly to the new spool; a spool weighed
mid-print only loses what is printed after the weighing.
