// Sample deck. Copy this file and replace the content.
#import "vanguard.typ": *

#show: deck.with(
  product: "vanguard",
  title: "Vanguard — hệ sinh thái",
  author: "vanguard-lint",
  date: "2026",
)

#cover(
  title: [Making agentic systems truly verifiable],
  subtitle: [Hệ công cụ để việc của agent kiểm chứng được, không chỉ được tin],
  kicker: "Vanguard ecosystem",
)

#slide("Một hệ, nhiều công cụ", eyebrow-text: "Hệ sinh thái")[
  #cards(
    columns: 3,
    card("vanguard-spec", kicker: "Spec")[Make stale specs visible, never silent.],
    card("vanguard-lend", kicker: "Access")[Lend agents access, keep the secret.],
    card("ledger", kicker: "State")[Shared work state, made deterministic.],
    card("copybara", kicker: "Migration")[Prove parity, do not just port.],
    card("workloop", kicker: "Factory")[Done means the contract says `DONE`.],
    card("arisu", kicker: "Investigation")[Read the system. Discover the limits.],
  )
]

#section(1, "vanguard-spec", note: "Tài liệu đặc tả phải trung thực với code.")

#quote-slide(kicker: "Câu hỏi cốt lõi")[
  Which documents have gone stale — and what exactly made them stale.
]

#slide("Nguyên tắc", eyebrow-text: "vanguard-spec")[
  #two-up(
    principles(
      ("Fresh only when attested", [staleness clears by a human `observe`.]),
      ("Never silently fresh", [a lost lock, a broken link: always red.]),
      ("One deterministic answer", [which docs are stale, and which commit did it.]),
      ("Machine-native output", [JSON envelope and exit bits for CI and agents.]),
    ),
    {
      terminal(title: "vanguard check --format pretty")[
        #text(fill: brand.red-bright, weight: "bold")[vanguard] #text(fill: brand.grey)[— minh hoạ] \
        #v(2pt)
        docs/CONTRACT.md #h(1fr) #text(fill: rgb("#7fd88f"), weight: "bold")[FRESH] \
        docs/ARCH.md #h(1fr) #text(fill: rgb("#e06c75"), weight: "bold")[STALE] \
        docs/ADR.md #h(1fr) #text(fill: rgb("#f5a742"), weight: "bold")[DIRTY] \
        docs/NEW.md #h(1fr) #text(fill: rgb("#9d7cd8"), weight: "bold")[UNOBSERVED]
      ]
      v(6pt)
      [Tag dùng trong bảng và đoạn văn:\ #verdict("fresh") #verdict("stale") #verdict("dirty") #verdict("unobserved")]
    },
  )
]

#slide("Agent gửi request, không cầm khoá", eyebrow-text: "vanguard-lend · arisu")[
  #v(20pt)
  #flow(
    ("agent", "arisu", "plugin", "vanguard-lend", "system"),
    labels: (none, none, [request \ without a key], [attaches \ the key]),
    accent: (3,),
    note: [no rule allows it → 403, nothing is sent],
  )
  #v(30pt)
  #callout(kind: "danger", title: "Giới hạn")[
    arisu is an early version without an independent security review.
  ]
]

#slide("Vòng đời 7 trạm, 3 điểm duyệt", eyebrow-text: "ADLC Factory")[
  #lifecycle((
    ("Triage", false), ("Spec", true), ("Build", false), ("Review", true),
    ("Verify", false), ("Ship", true), ("Monitor", false),
  ))
  #v(34pt)
  #stats(
    ("4", "tầng kiến trúc"),
    ("7", "trạm vòng đời"),
    ("3", "cổng phê duyệt của con người"),
    ("2", "giao diện điều khiển: REST và MCP"),
  )
]

#slide("Hai lệnh giữ toàn bộ hợp đồng", eyebrow-text: "Quickstart")[
  #two-up(
    ratio: (1fr, 1.2fr),
    [
      ```sh
      # decide
      vanguard check --format text

      # attest, after a real review
      vanguard observe DOC-ID
      ```
    ],
    vtable(
      header: ("Lệnh", "Vai trò"),
      [`check`], [Quyết định tài liệu nào đã cũ],
      [`observe`], [Con người xác nhận đã rà soát],
      [`init`], [Dựng kho `.vanguard/`],
    ),
  )
]

#closing(links: ("github.com/vanguard-lint", "vanguard-lint.github.io"))
