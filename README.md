# IG meta-syn member poll 2027

A short bilingual (DE/EN) member poll for the DGPs interest group IG meta-syn, served with GitHub Pages:
https://cyplessen.github.io/metasyn-poll/

- `index.html`: the whole poll, one file, no external fonts, scripts or trackers.
- Answers are stored in Supabase (EU, Frankfurt). The public key in the page can only insert rows, never read them.
- `supabase-setup.sql`: creates the `responses` and `contacts` tables with insert-only access.
- Contact details for the screening-partner pool go to a separate table with no shared id, so answers stay anonymous.

Results: Supabase dashboard > Table Editor > responses > Export to CSV.

Preview without saving answers: set `supabaseUrl` to "" in `index.html` (demo mode logs to the console).
