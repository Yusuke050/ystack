# ystack

信用して任せられるマネージャーを作るためのスキル集。[pstack](https://github.com/cursor/plugins/tree/main/pstack)（MIT License, Copyright (c) 2026 Lauren Tan）の考え方を元に、新しく書いている。

## 入れ方

```
/plugin marketplace add Yusuke050/ystack
/plugin install ystack@ystack
```

## 構成

- マネージャー（`/ystack:manager`）：中心。作業1件を、信頼して任せられる形で受け持つ。作業役（`ystack:worker`）を立てて進める。
- 要件をすり合わせる（`/ystack:shape`）：作る前に、何を作るかの要件を返信で見せ、ユーザーと会話で直していく。マネージャーが作る前に使い、そろったらそのまま作り始める。統括が初期のコンセプトを詰めるときにも使う。プロダクトの企画にも、プロジェクトの中の作業にも使う。
- 統括（`/ystack:director`）：プロジェクトや環境全体を受け持つ。初期のコンセプトの壁打ちなど、自分でやったほうが早いことは自分でやり、作業を切り分けられるようになったら、マネージャーを並べて任せる。herdr が要る。
- 原則：全員で共有する。
- 判断してよいこと（`skills/manager/judgment-calls.md`）：原則ではないが、聞かずに判断してよいこと。振り返りで足していく。消すこと、後戻りできないことは入れない。

## 方針

- 手順書（`skills/manager/playbooks/`）は bug-fix、feature、investigation、opening-a-pr の4つから始める。ほかは振り返り（`reflect`）の提案で足す。
- プロジェクトごとの決まり（PR の形、言語の決まりなど）はこのリポジトリに入れず、各プロジェクトに置く。
