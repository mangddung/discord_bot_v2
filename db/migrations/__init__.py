from sqlalchemy import inspect
from utils.logger import logger


def run_migrations(engine):
    """create_all은 기존 테이블에 컬럼을 추가하지 않으므로 누락 컬럼을 보강한다"""
    with engine.begin() as conn:
        # 382a2c9: guild_server_settings.server_type 추가
        cols = [c["name"] for c in inspect(conn).get_columns("guild_server_settings")]
        if "server_type" not in cols:
            conn.exec_driver_sql("ALTER TABLE guild_server_settings ADD COLUMN server_type VARCHAR NOT NULL DEFAULT 'minecraft'")
            logger.info("DB migration: guild_server_settings.server_type 컬럼 추가")
