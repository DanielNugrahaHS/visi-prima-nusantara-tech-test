resource "aws_vpc_peering_connection" "eks_rds" {
  vpc_id        = var.eks_vpc_id
  peer_vpc_id   = var.rds_vpc_id
  auto_accept   = true

  tags = {
    Name = "${var.env}-eks-rds-peering"
  }
}
