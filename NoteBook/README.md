# Movie Rental Data Warehouse

Reviewed copy of [the original project](https://github.com/maliknihad004/Datawarehouse), based on commit 54b5a785f01a15ba57ea0ea4fa8229f46e34b971. The original report and its authorship are preserved. Follow course rules and obtain any required permission before submitting reused work.

## Files

- `dw_report_final.docx` — original seven-section design report
- `sql/EER.png` — original conceptual diagram
- `sql/film_dw.sql` — reviewed warehouse schema (DDL only)
- `NoteBook/movies_dw_analysis04__2_.ipynb` — revised ETL and ten analysis queries
- `MODEL.md` — implementation mapping and review notes

## Running the optional implementation

1. Install MySQL and import the official [Sakila sample database](https://dev.mysql.com/doc/sakila/en/).
2. Install Python and Jupyter. In the notebook, run the dependency installation cell.
3. Set the environment variable MYSQL_PASSWORD before launching Jupyter. Optionally set MYSQL_USER, MYSQL_HOST and MYSQL_PORT. Do not commit credentials.
4. Run the notebook from the repository root or NoteBook directory. It creates a dedicated `film_dw_reviewed` database and performs a full refresh of its eight tables. Use a separate local database, not a production environment.
5. Verify the pre-load and post-load checks and run the ten analysis cells.

The previous populated DW dump was omitted because it contained repeated transactions. The source dump was also omitted; use the official sample database instead. Saved notebook outputs were cleared to prevent presenting old results as new. The revised implementation has not been executed against MySQL in this environment; the report and diagram remain the original conceptual design.
