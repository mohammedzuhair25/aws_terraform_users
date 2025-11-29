
# Create IAM user login profiles with initial passwords
resource "aws_iam_user_login_profile" "users" {
  #count = length(var.project-sapphire-users)
  for_each = aws_iam_user.users
  user = each.value.name
  password_length = 12
  password_reset_required = true


}

resource "aws_iam_account_alias" "alias" {
  account_alias = "mohammed-25"
    lifecycle {
    prevent_destroy = true
  }

}