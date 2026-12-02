from app.cli import main


def test_health(capsys):
    assert main(["health"]) == 0
    assert '"ok"' in capsys.readouterr().out
