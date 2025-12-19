import { forwardQuery, reverseQuery } from '../model/logic';
import { GenderType, RelationNode, GenderOption } from '../model/Types';

@Entry
@Component
struct GenerationsCalculator {
  // 状态变量
  @State result: string = "请选择关系链查询";
  @State relationChain: string[] = ["我"];
  @State currentGender: GenderType = "男";

  // 关系节点配置 - 使用显式类型
  private relationNodes: RelationNode[] = [
    { label: "父", description: "父亲" },
    { label: "母", description: "母亲" },
    { label: "兄", description: "哥哥" },
    { label: "弟", description: "弟弟" },
    { label: "姐", description: "姐姐" },
    { label: "妹", description: "妹妹" },
    { label: "夫", description: "丈夫" },
    { label: "妻", description: "妻子" },
    { label: "子", description: "儿子" },
    { label: "女", description: "女儿" },
    { label: "爷", description: "祖父" },
    { label: "奶", description: "祖母" }
  ];

  // 性别选项配置
  private genderOptions: GenderOption[] = [
    { value: "男", color: "#1890ff" },
    { value: "女", color: "#eb2f96" }
  ];

  build() {
    Column() {
      // 1. 标题
      Text("辈分计算器")
        .fontSize(32)
        .fontWeight(700)
        .margin({ bottom: 20 })
        .fontColor('#1a1a1a');

      // 2. 结果展示卡片
      Column() {
        Text("查询结果")
          .fontSize(16)
          .fontColor('#666666')
          .margin({ bottom: 15 });
        Text(this.result)
          .fontSize(28)
          .fontWeight(700)
          .fontColor('#1677ff')
          .textAlign(TextAlign.Center)
          .height(40);
      }
      .width('100%')
      .backgroundColor('#ffffff')
      .padding(25)
      .borderRadius(16)
      .shadow({ radius: 8, color: '#00000010', offsetX: 0, offsetY: 2 })
      .margin({ bottom: 25 });

      // 3. 性别选择栏
      Row() {
        Text("性别选择：")
          .fontSize(18)
          .fontColor('#333333')
          .margin({ right: 15 });

        ForEach(this.genderOptions, (item: GenderOption) => {
          Button(item.value)
            .width(100)
            .height(40)
            .backgroundColor(this.currentGender === item.value ? item.color : "#f5f5f5")
            .fontColor(this.currentGender === item.value ? "#fff" : "#666")
            .fontSize(16)
            .margin({ right: 10 })
            .borderRadius(8)
            .onClick(() => {
              this.currentGender = item.value;
            });
        })
      }
      .margin({ bottom: 25 })
      .width('100%')
      .justifyContent(FlexAlign.Start);

      // 4. 当前关系链展示
      Column() {
        Text("当前关系链")
          .fontSize(16)
          .fontColor('#666666')
          .margin({ bottom: 10 });

        Text(this.relationChain.join(" → "))
          .fontSize(20)
          .fontWeight(600)
          .fontColor('#1a1a1a')
          .padding(15)
          .backgroundColor('#f9f9f9')
          .width('100%')
          .textAlign(TextAlign.Center)
          .borderRadius(12)
          .border({ width: 2, color: '#e8e8e8' });
      }
      .width('100%')
      .margin({ bottom: 25 });

      // 5. 关系节点选择区
      Text("选择关系节点")
        .fontSize(18)
        .fontColor('#333333')
        .margin({ bottom: 15 })
        .width('100%')
        .textAlign(TextAlign.Start);

      Flex({ wrap: FlexWrap.Wrap, justifyContent: FlexAlign.Start }) {
        ForEach(this.relationNodes, (item: RelationNode) => {
          Column() {
            Text(item.label)
              .fontSize(24)
              .fontWeight(600)
              .fontColor('#1677ff');
            Text(item.description)
              .fontSize(12)
              .fontColor('#666666')
              .margin({ top: 2 });
          }
          .width(70)
          .height(70)
          .backgroundColor('#ffffff')
          .justifyContent(FlexAlign.Center)
          .alignItems(HorizontalAlign.Center)
          .borderRadius(12)
          .border({ width: 2, color: '#e8e8e8' })
          .margin({ right: 12, bottom: 12 })
          .onClick(() => {
            this.relationChain.push(item.label);
          });
        })
      }
      .width('100%')
      .margin({ bottom: 20 });

      // 6. 操作按钮区
      Row() {
        // 清空按钮
        Button("清空")
          .width(100)
          .height(45)
          .fontSize(16)
          .backgroundColor('#f5f5f5')
          .fontColor('#666666')
          .borderRadius(8)
          .margin({ right: 15 })
          .onClick(() => {
            this.relationChain = ["我"];
            this.result = "请选择关系链查询";
          });

        // 正向查询按钮
        Button("正向查询")
          .width(120)
          .height(45)
          .fontSize(16)
          .backgroundColor('#1677ff')
          .fontColor('#ffffff')
          .borderRadius(8)
          .margin({ right: 15 })
          .onClick(() => {
            this.result = forwardQuery(this.relationChain, this.currentGender);
          });

        // 反向查询按钮
        Button("反向查询")
          .width(120)
          .height(45)
          .fontSize(16)
          .backgroundColor('#52c41a')
          .fontColor('#ffffff')
          .borderRadius(8)
          .onClick(() => {
            this.result = reverseQuery(this.relationChain, this.currentGender);
          });
      }
      .width('100%')
      .justifyContent(FlexAlign.Center);
    }
    .width('100%')
    .height('100%')
    .padding(20)
    .backgroundColor('#f0f2f5')
    .alignItems(HorizontalAlign.Center)
    .justifyContent(FlexAlign.Start);
  }
}