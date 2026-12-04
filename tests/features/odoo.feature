Feature: Odoo Container Image
    In order to run Odoo
    As a K8S admin
    I want an enhanced Odoo container image

    Scenario Outline: The Odoo container has been built
        Given the TestInfra host with URL "docker://odoo" is ready
        When the TestInfra file is <container_file>
        And the TestInfra user is "odoo"
        Then the TestInfra user is present
        And the TestInfra user uid is 100
        And the TestInfra user gid is 101
        And the TestInfra file is present
        And the TestInfra file owner is root
        And the TestInfra file group is root
        And the TestInfra file mode is 0o755

        Examples:
        | container_file                |
        | /usr/local/bin/backup.sh      |
        | /usr/local/bin/healthcheck.sh |
        | /usr/local/bin/restore.sh     |

    Scenario: Restore
        Given the TestInfra host with URL "docker://odoo" is ready
        When the TestInfra command is "/usr/local/bin/restore.sh -a secret -d odoo -f /mnt/restore/odoo.zip"
        Then the TestInfra command return code is 0
        And the TestInfra command "aws" exists in path

    Scenario: Backup
        Given the TestInfra host with URL "docker://odoo" is ready
        When the TestInfra command is "/usr/local/bin/backup.sh -a secret -d odoo -f /tmp/test-backup.zip"
        Then the TestInfra command return code is 0

    Scenario: Backup Archive
        Given the TestInfra host with URL "docker://odoo" is ready
        When the TestInfra file is /tmp/test-backup.zip
        Then the TestInfra file is present
        And the TestInfra file owner is odoo
        And the TestInfra file group is odoo
