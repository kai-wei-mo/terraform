resource "aws_iam_user" "this" {
  name = "mcp-aws"
}

resource "aws_iam_user_policy_attachment" "this" {
  for_each = local.policies

  user       = aws_iam_user.this.name
  policy_arn = each.value
}

resource "aws_iam_access_key" "this" {
  user = aws_iam_user.this.name
}
