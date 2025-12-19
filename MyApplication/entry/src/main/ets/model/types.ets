// Types.ets - 定义所有类型
export type GenderType = "男" | "女";

export interface RelationNode {
  label: string;
  description: string;
}

export interface GenderOption {
  value: GenderType;
  color: string;
}