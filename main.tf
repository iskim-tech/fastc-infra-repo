module "eks" {
  # eks 모듈에서 사용할 변수 정의
  source = "./modules/eks-cluster"
  cluster_name = "fast-cluster"
  cluster_version = "1.30"
  vpc_id = "vpc-0384a181ffe495075"

  private_subnets = ["subnet-0754ceefcaa8dff89", "subnet-0fd456682190150af"]
  public_subnets  = ["subnet-0a6af55177b048555", "subnet-04a1f7d85eba8a4f9"]
}
