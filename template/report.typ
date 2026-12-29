// Sample report. Copy this file and replace the content.
#import "vanguard.typ": *

#show: report.with(
  product: "spec",
  title: "Giữ tài liệu đặc tả trung thực với code",
  subtitle: "Specs go stale. Vanguard makes the staleness visible.",
  kicker: "Báo cáo kỹ thuật",
  author: "vanguard-lint",
  date: "2026",
  version: "0.1",
  status: "Draft",
)

= Tóm tắt

Vanguard is a standalone command-line tool that keeps specification documents honest. Công cụ quản lý tài liệu đặc tả (markdown, JSON, YAML), kiểm tra cấu trúc và trả lời một câu hỏi theo cách tất định:

#quote(block: true)[Which documents have gone stale — and what exactly made them stale.]

#callout(kind: "tip", title: "Dùng khi")[
  Tài liệu mà sai lệch của nó gây hậu quả: design doc, runbook, quy tắc cho agent, glossary. Ghi chú nháp thì cứ làm như thường.
]

= Nguyên tắc

#principles(
  ("Fresh only when attested", [staleness clears by a human `observe`, committed to git.]),
  ("Never silently fresh", [a lost lock, a broken link, a bad file: always red.]),
  ("One deterministic answer", [which docs are stale, and which commit did it.]),
  ("Zero opinions", [the engine owns only identity, watches, and the lock.]),
  ("Machine-native output", [JSON envelope and exit bits for CI and agents.]),
)

= Cách hoạt động

== Đường đi của một lần kiểm tra

#figure(
  flow(("thay đổi code", "vanguard check", "verdict", "observe"), accent: (1,)),
  caption: [Staleness được tính từ git, không do ai phán đoán.],
)

== Lệnh

```sh
vanguard init
vanguard check --format text
vanguard observe DOC-ID
```

#figure(
  vtable(
    header: ("Verdict", "Ý nghĩa minh hoạ", "Việc cần làm"),
    verdict("fresh"), [Đã được xác nhận và chưa đổi], [Không cần làm gì],
    verdict("stale"), [Thứ tài liệu theo dõi đã đổi], [Rà soát rồi `observe`],
    verdict("dirty"), [Có thay đổi chưa commit], [Commit trước],
    verdict("unobserved"), [Chưa từng được xác nhận], [Rà soát lần đầu],
  ),
  caption: [Các verdict và màu tương ứng với bản in của CLI.],
)

= Phạm vi hệ sinh thái

#vtable(
  columns: (auto, 1fr),
  header: ("Công cụ", "Vấn đề giải quyết"),
  [`vanguard-spec`], [Tài liệu đặc tả cũ đi mà không ai biết.],
  [`vanguard-lend`], [Agent cần gọi API nhưng không được cầm khoá.],
  [`ledger`], [Trạng thái công việc trôi dạt trong chat và markdown.],
  [`copybara`], [Chứng minh hành vi sau migration không đổi.],
  [`workloop`], [Biến issue thành DAG và chỉ đóng node khi có contract.],
)

= Giới hạn

#callout(kind: "danger")[
  Đây là tài liệu mẫu để minh hoạ bố cục. Thay nội dung bằng số liệu đã kiểm chứng trước khi phát hành.
]

#callout(kind: "note")[
  Một báo cáo nên nêu rõ điều *chưa* được kiểm chứng, giống mục _Limits_ trong README của các repo.
]

= Bước tiếp theo

+ Cài CLI: `npm install -g @vanguard-lint/vanguard-spec`
+ Khởi tạo kho bằng `vanguard init`
+ Gắn `vanguard check` vào CI
