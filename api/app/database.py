"""Conexão com o PostgreSQL (mesmo banco criado na Entrega 3)."""
import os
from contextlib import contextmanager

from dotenv import load_dotenv
from psycopg2.extras import RealDictCursor
from psycopg2.pool import SimpleConnectionPool

load_dotenv()

pool: SimpleConnectionPool | None = None


def init_pool():
    global pool
    pool = SimpleConnectionPool(
        1, 10,
        host=os.getenv("DB_HOST", "localhost"),
        port=os.getenv("DB_PORT", "5432"),
        dbname=os.getenv("DB_NAME", "adocao_animais"),
        user=os.getenv("DB_USER", "postgres"),
        password=os.getenv("DB_PASSWORD", ""),
    )


def close_pool():
    if pool:
        pool.closeall()


@contextmanager
def get_cursor():
    """Entrega um cursor; faz commit se tudo der certo e rollback se der erro."""
    conn = pool.getconn()
    try:
        with conn.cursor(cursor_factory=RealDictCursor) as cur:
            yield cur
        conn.commit()
    except Exception:
        conn.rollback()
        raise
    finally:
        pool.putconn(conn)
