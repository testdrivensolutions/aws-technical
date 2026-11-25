data "aws_iam_openid_connect_provider" "github_oidc" {
  url = "https://token.actions.githubusercontent.com"
}

data "aws_iam_policy_document" "github_plan_assume_role_policy" {
    statement {
        principals {
            type        = "Federated"
            identifiers = [data.aws_iam_openid_connect_provider.github_oidc.arn]
        }
        actions = ["sts:AssumeRoleWithWebIdentity"]
        condition {
            test     = "StringEquals"
            variable = "token.actions.githubusercontent.com:aud"
            values   = ["sts.amazonaws.com"]
        }
        condition {
            test     = "StringEquals"
            variable = "token.actions.githubusercontent.com:sub"
            values   = ["repo:${var.github_repo}:pull_request"]
        }
    }
}

resource "aws_iam_role" "github_plan_role" {
    name               = "github-plan-role"
    assume_role_policy = data.aws_iam_policy_document.github_plan_assume_role_policy.json
}

resource "aws_iam_role_policy_attachment" "github_readonly_policy_attachment" {
    role       = aws_iam_role.github_plan_role.name
    policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

data "aws_iam_policy_document" "state_access" {
    statement {
        sid       = "ListStateBucket"
        actions   = ["s3:ListBucket"]
        resources = [
            "arn:aws:s3:::${var.state_bucket_name}"
        ]
        condition {
            test     = "StringLike"
            variable = "s3:prefix"
            values   = [
                var.state_bucket_key_prefix,
                "${var.state_bucket_key_prefix}/*"
            ]
        }
    }
    statement {
        sid       = "ReadStateObjects"
        actions   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject"]
        resources = [
            "arn:aws:s3:::${var.state_bucket_name}${var.state_bucket_key_prefix}/*"
        ]
    }
}

resource "aws_iam_role_policy" "state_access_policy" {
    name   = "state-access-policy"
    role   = aws_iam_role.github_plan_role.id
    policy = data.aws_iam_policy_document.state_access.json
}