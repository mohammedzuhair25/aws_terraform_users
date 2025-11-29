
# Create IAM users for project sapphire


resource "aws_iam_user" "users" {
  #count = length(var.project-sapphire-users)
  for_each = toset(var.project-sapphire-users)
  name  = each.value

  tags = {
    Description = "IAM user for project sapphire"
  }
}

# Attach AmazonS3ReadOnlyAccess policy to the developers group

resource "aws_iam_group_policy_attachment" "AmazonS3ReadOnlyAccess" {
  group      = aws_iam_group.developers.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3ReadOnlyAccess"
}

resource "aws_iam_user_policy_attachment" "allow_password_change" {
  #count      = length(varaws_iam_user.users
  for_each = aws_iam_user.users
  user       = each.value.name
  policy_arn = "arn:aws:iam::aws:policy/IAMUserChangePassword"
}

# Create IAM group 'developers' and add users to it

resource "aws_iam_group" "developers" {
  name = "developers"
  path = "/users/"
}

# Add users to the 'developers' group

resource "aws_iam_group_membership" "team" {
  name = "admins-membership"

  users = [
    for u in aws_iam_user.users : u.name
  ]

  group = aws_iam_group.developers.name
}
