# 소개

이 실습에서는 위스콘신 유방암 데이터 세트에서 랜덤 포레스트를 사용해 특징 중요도를 비교하고 서로 상관된 특징을 군집화합니다. `sklearn.inspection` 모듈의 `permutation_importance` 함수로 순열 중요도를 계산하고 트리 기반 중요도와 비교한 뒤, 계층적 군집화로 다중공선성 특징을 묶는 방법을 알아봅니다.

## VM 팁

VM 시작이 완료되면 왼쪽 위 모서리를 클릭해 **Notebook** 탭으로 전환한 다음, [Jupyter Notebook](https://support.labex.io/en/labex-vm/jupyter)에서 실습을 진행합니다.

Jupyter Notebook이 완전히 로드될 때까지 몇 초 정도 기다려야 할 수 있습니다. Jupyter Notebook의 제한으로 인해 작업 검증은 자동화할 수 없습니다.

학습 중 문제가 생기면 Labby에게 문의해 주세요. 세션이 끝난 뒤 피드백을 보내 주시면 문제를 신속하게 해결하겠습니다.
