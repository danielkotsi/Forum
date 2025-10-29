package sqlite

import (
	"context"
	"database/sql"
	"fmt"
	"forum/internal/utils"
	"os"
)

type DBlogger struct {
	DB      *sql.DB
	logfile *os.File
}

func (l *DBlogger) LogExecContext(ctx context.Context, q string, args ...any) (sql.Result, error) {

	qtolog := utils.FormatLoggingQuery(q, args...)
	l.logfile.WriteString(qtolog)
	return l.DB.ExecContext(ctx, q, args...)
}

func (l *DBlogger) LogExec(q string, args ...any) (sql.Result, error) {
	qtolog := utils.FormatLoggingQuery(q, args...)
	fmt.Println(qtolog)
	return l.DB.Exec(q, args...)
}
