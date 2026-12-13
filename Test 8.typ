#import "@preview/syntree:0.3.1": listtree
#import "@preview/larrow:1.1.0": label-arrow
#set page(height: 10cm)

#listtree[
  - TP
    - ^NP
      - les feuilles
    - T'
      - T
        - tombaient <t-end>
      - VP#sub[main]
        - V'
          - ^AdvP
            - toujours
          - V'
            - #strike[V]
              - #strike[tombaient] <t-start>
]

#label-arrow(<t-start>, <t-end>, bend: -100,
  from-offset: (-5pt, -5pt), to-offset: (20pt, -15pt))