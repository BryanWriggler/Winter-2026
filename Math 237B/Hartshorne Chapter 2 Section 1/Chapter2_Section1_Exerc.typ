#import "../../macros.typ": *

//setup basics
#import "@preview/rubber-article:0.4.1": *
#import "@preview/ergo:0.2.0": *
#import "@preview/fletcher:0.5.8" as fletcher: *

//basic template setup
#show: article.with(
  header-display: true,
  eq-numbering: "(1.1)",
  eq-chapterwise: true,
  margins: 1.0in,
)
#show: ergo-init.with(
    colors: ergo-colors.penumbra-light,  
    styles: ergo-styles.sidebar2, 
    breakable: true,
    inline-qed: true
)

//start document
#maketitle(
  title: "Hartshorne Chapter 2 Section 1 Practice",
  authors: ("Zih-Yu Hsieh",),
  date: datetime.today().display("[month repr:long] [day], [year]"),
)

#set enum(numbering: "(a)")

= D//1
#problem[
  Let $A$ be an abelian group, and define the #emph[constant presheaf] associated to $A$ on the topological space $X$ to be the presheaf $U mapsto A$ for all $U != emptyset$, with the restriction maps be the identity. Show that the constant sheaf is the sheafification this presheaf.
][
  Here, can assume $A!=0$ (as the zero case is always a sheaf regardless, in fact the initial / final object in $Sh(X)$).


  Let $C_A:O(X)^op -> Ab$ be the constant presheaf $C_A (U)=A$ for all nonempty open subset $U subset.eq X$ (and $C_A (emptyset) = 0$). Even though the condition is stronger than the one given in Krishna's class, it's still not a sheaf in general: Given $U,V subset.eq X$ two nonempty open subsets such that $U sect V = emptyset$. Then, for any distinct $a,b in A$, let $a in F(U)$ and $b in F(V)$, then their restriction onto the intersection is $a|_(U sect V) = 0 = b|_(U sect V)$, which they always agree on the intersection.

  Yet, there doesn't exist any $c in F(U union V)$, such that $c|_U=a$ and $c|_V= b$ (as the restriction should keep $c$). So, in general the gluing condition fails.

  \ 

  Now, to consider its sheafification, let's first talk about its stalks: Given any $x in X$, notice the stalk $(C_A)_x = A$,since given any open neighborhood $U,V subset.eq X$ of $x$, any $a in F(U) = A$ and $b in F(V) = A$ are equivalent iff there exists $c in F(W)$ for some open subset $W subset.eq U sect V$, such that $a|_W = c = b|_W$. Yet, with all restriction of nonempty open subsets being identity, one has $a=b=c$. Now, notice that any open neighborhood of $x$ has nontrivial intersection, so one has $a in F(U)$ and $b in F(V)$ satisfies $a tilde b$ iff $a=b$, hence the direct limit is $A$ itself.

  So, the sheafification $(C_A)^Sh (U) = {"functions "s:U -> union.sq.big_(x in U)F_x = union.sq.big_(x in U)A}$ can be thought of as all functions $s:U -> A$, such that all $x in U$ has some open neighborhood $x in V subset.eq U$ and element $t in F(V) = A$, such that all $y in V$ satisfies $s(y) = t_y = t$.

  \ 

  Notice that this implies all functions in $(C_A)^Sh (U)$ is locally constant. Which, we claim that if $A$ endows with discrete topology, then the set $C_A^Sh (U)$ is precisely $Hom_(Top)(U, A)$:

  - Suppose $s in C_A^Sh (U)$, then for any element $a subset.eq A$, one has any $x in s^(-1)(a)$ having some open neighborhood $x in V_x subset.eq X$, and some $t in F(V_x)$, such that $s(y) = t_y = t in A$ for all $y in V$. As a result, $a = s(x) = t$, so one has $V_x subset.eq s^(-1)(a)$, showing the openness of $s^(-1)(a)$.

    Then, since all open subsets in $A$ are union of singletons, then any subset $V subset.eq A$ (which is open) automatically has $s^(-1)(V)$ being open (as it's union of $s^(-1)(a)$, $a in V$). This shows that $s$ is continuous, or $C_A^Sh (U) subset.eq Hom_(Top)(U,A)$.

    \ 

  - Suppose $s in Hom_(Top)(U,A)$, then it's clear that all $x in U$ has $s(x) in A = F_x$; on the other hand, let $a:= s(x)$, and consider the open subset $x in s^(-1)(a) subset.eq U$: Take $a in F(s^(-1)(a))$, one automatically has all $y in s^(-1)(a)$ satisfies $s(y) = a = a_y in F_y$, so the condition for $C_A^Sh (U)$ is trivially satisfied. Hence, $Hom_(Top)(U,A) subset.eq C_A^Sh (U)$.

  This proves that the constant sheaf $C_A^Sh (\_) = Hom_(Top)(\_, A)$ as functor.
]

#pagebreak()

= D//2
#problem[
  + For any morphism of sheaves on $X$, say $phi:F -> G$, show that for each point $P in X$,$Ker(phi)_P tilde.equiv ker(phi_P)$, and $Im(phi)_P tilde.equiv im(phi_P)$.
  + Show that $phi$ is injective (resp., surjective) iff the induced map on the stalks $phi_P$ is injective (resp., surjective) for all $P$.
  + Show that a sequence $F -> G -> H$ of sheaves and morphisms is exact iff for each $P in X$ the corresponding sequence of stalks is exact as a sequence of abelian groups. 
][
  Here, we'll use capital letter for the case in sheaves, and lower case letter for the case in abelian groups.

  \ 

  + #text(weight: "bold")[Kernel:]

    For the kernel part it's relatively easy, as ther kernel in $PreSh(X)$ and $Sh(X)$ agrees with each other. Consider $Ker(phi)_P = colim_(U in.rev P)Ker(phi(U))$ (where $Ker(phi(U)) subset.eq F(U)$ as set kernel of $phi(U)$). Now, consider the following diagram for all $P in U$:
    #set align(center)
    #diagram($
               F(U) edge(->,script(phi(U))) edge("d",->, script(pi_F)) & G(U) edge("d", ->, script(pi_G))\ 
               F_p edge(->, script(phi_P), #right) & G_P
             $)
    #set align(left)
    Which, one has $s_P in ker(phi_P)$ iff $phi_P (s_P)=0$, hence there exists some open subset $V subset.eq U$, such that some representative of $s_P$, say $s in F(V)$, satisfies $phi(s) = 0 in G(V)$, showing that $s_P$ has a representative using an element of $Ker(phi)_P$ (also, the converse holds, as if it's part of $Ker(phi)_P$, then its representative in some $F(V)$ gets evaluated to $0$). This shows that with respect to inclusion $Ker(phi)arrow.hook F$, we have $Ker(phi)_P ->> ker(phi_P)$ (it maps into $ker(phi_P)$ by some obvious diagram chase).

    Now, to show $Ker(phi)_P ->> ker(phi_P)$ is injective, suppose some $s_P in Ker(phi_P)$ gets mapped to $0$, take a representation $s' in Ker(phi)(U)arrow.hook F(U)$, we see that $s'_P = 0$ by that claim, hence restricting to some $P in V subset.eq U$ we must have $s'|_V = 0$, showing $s_P = (s'|_V)_P = 0$ in $Ker(phi)$ also.

    So, group wise one can conclude that $Ker(phi)_P = ker(phi_P)$ (since one can view the direct limit of $Ker(phi)$, as including into $F$, then take the direct limit).

    \ 

    #text(weight: "bold")[Image:]

    For the image part, as the functor is now different, the direct association is harder to draw. Originally, the $im(phi)(U) := im(phi(U))$. However, using similar claims as for the kernel, notice one has $im(phi)_x tilde.equiv im(phi_x)$ (since in the category of presheaves, image is a kind of kernel, so the direct limit should be preserved using the same logic).
    
    Now, the sheafification has $Im(phi)(U) := {"functions " s:U -> union.sq.big_(x in U)im(phi)_x}$ that satisfies other sheafification conditions. In particular, when taking the direct limit $Im(phi)_P$ for any $P in X$, define the map $"ev": Im(phi)_P -> im(phi)_P tilde.equiv im(phi_P)$ by $"ev"(s_P):= s(P)$ for its representative $s in G(U)$ (for some open neighborhood $P in U subset.eq X$).

    First, this is well-defined (as any two functions defined on some open neighborhood of $P$ must agree on some smaller neighborhood of $P$ if they're identified as the same in direct limit, hence the same on $P$). Second, it's a group homomorphism, as given any $s_P, t_P in Im(phi)_P$, take some common neighborhood $W$ that their representatives $s,t in F(W)$ are defined, one has $(s+t)_P = s_P+t_P$, so $"ev"(s_P+t_P)= (s+t)(P) = s(P)+t(P) = "ev"(s)+"ev"(t)$.

    \ 

    Now, to prove it's an isomorphism, let's tackle the two properties respectively:
    - If $"ev"(s_P)=0$, then $s(P)=0$. However, by the definition of sheafification, there exists some open neighborhood $P in V subset.eq U$ and $t in G(V)$, such that $s(Q) = t_Q$ for all $Q in V$; as a result, one has $s(P) = t_P = 0$, so within some open neighborhood $P in W subset.eq V$, one has $t|_W = 0 in G(W)$. Hence, one has $s|_W = 0$ also, so $s_P = 0$, showing injectivity of $"ev"$ function.

    \ 

    - Now, pick any $s'_P in im(phi)_P$, take its representative $s' in im(phi(U))$ for some open neighborhood $P in U subset.eq V$. Now, consider $s'$ as a function $U -> union.sq.big_(x in U)im(phi)_P$, one simply has $s'(P) = s'_P$. Which, take $s'$ as a function in $Im(phi)(U)$ and its image in the direct limit, it satisfies what we want (since $s'$ has evaluation of $P$ to be $s'_P$, this is precisely what we want). Hence, $"ev"$ is surjective.

    With the $"ev":Im(phi)_P -> im(phi)_P tilde.equiv im(phi_P)$ being an isomorphism, WLOG one can conclude that $Im(phi)_P = im(phi_P)$ if desired.

    \ 

    \ 

  + One has $phi$ being injective $<==>$ all open subset $U subset.eq X$ has $phi(U)$ being injective $<==>$ $Ker(phi)(U)=0$ for all open subset $U subset.eq X$ $<==>$ its direct limit $Ker(phi)_P = 0$ for all $P in X$ $<==>$ $ker(phi_P)=0$ for all $P in X$, or $phi_P$ is injective (where, the last eqquivalence is given by (a), the other parts are given by the fact that kernels in $Sh(X)$ and $PreSh(X)$ coincide).

    \ 

    On the other hand, one has $phi$ being surjective $<==>$ $Im(phi)(U) tilde.equiv G(U)$ for all open subset $U subset.eq X$ $<==>$ the direct limit $Im(phi)_P tilde.equiv G_P$ for all $P in X$ $<==>$ $im(phi_P) tilde.equiv G_P$ for all $P in X$, or $phi_P$ is surjective (where, the second equivalence is given by the isomorphism of sheaves and stalks).

    \ 

    \ 

  + Given morphisms of sheaves $f:F->G$ and $g:G -> H$, one has $F->G->H$ being an exact sequence $<==>$ $Im(f) tilde.equiv Ker(g)$ $<==>$ their direct limit $im(f_P) tilde.equiv Im(f)_P tilde.equiv Ker(g)_P tilde.equiv ker(g_P)$ for all $P in X$ $<==>$ the morphisms $f_P:F_P -> G_P$ and $g_P:G_P -> H_P$ has $F_P->G_P -> H_P$ being exact.
]

#pagebreak()

= D//3
#problem[
  + Let $phi:F->G$ be a morphism of sheaves on $X$. Show that $phi$ is surjective iff the following condition holds: for every open set $U subset.eq X$, and for every $s in G(U)$, there is a covering ${U_i}$ of $U$, and elements $t_i in F(U_i)$, such that $phi(t_i) = s|_(U_i)$ for all $i$.
  + Give an example of a surjective morphism of sheaves $phi:F -> G$, and an open set $U$ such that $phi(U): F(U) -> G(U)$ is not surjective.
][
  + $==>:$
    
    Suppose $phi$ is surjective as a morphism of sheaves, this implies the sheaf $Im(phi) tilde.equiv G$ (in particular, given that $Im(phi)(U) = {"locally constant functions "s:U -> union.sq.big_(x in U)im(phi)_x}$). Which, given $s in G(U)$, for every $x in U$ there exists $x in W_x subset.eq U$ and a section $r^((x)) in im(phi)(W_x)$, such that $s(y) = r^((x))_y$ for all $y in W_x$.

    Then, notice that $s|_(W_x) = overline(r^((x))):W_x -> union.sq.big_(x in W_x)im(phi)_x$, which under the embedding of presheaves $im(phi)-> Im(phi)$ we see that $s|_(W_x)=r^((x))$, hence by surjectivity of $phi:F->>im(phi)$ as a presheaf morphism, there exists $t^((x)) in F(W_x)$, such that $phi(t^((x)))=r^((x)) = s|_(W_x)$. So, take the covering to be ${W_x}_(x in U)$ and $t^((x)) in F(W_x)$, we have the described property.

    \

    $<==:$

    Suppose the described property is given, we claim that all section $s in G(U)$ can be realized as an element in $Im(phi)(U)$ (of course, $Im(phi)$ is a subsheaf of $G$ by construction, as sheafification is exact).

    Take a cover ${U_i}$ of $U$, such that $s|_(U_i) = phi(t_i)$ for some collection of $t_i in F(U_i)$. Then, notice when realizing $s$ as a locally constant function $overline(s):U->union.sq.big_(x in U)G_U$, we see all $x in U$ (suppose $x in U_i$) satisfies $overline(s)(x) = s_x = (s|_(U_i))_x = (phi(t_i))_x = phi_x ((t_i)_x) in im(phi)_x$, so it's a function $overline(s):U->union.sq.big_(x in U)im(phi)_x$. Moreover, it's locally constant with respect to the presheaf $im(phi)$, as on each $U_i$, we see $overline(s)(y) = s_y = phi(t_i)_y$ for $phi(t_i) in im(phi)(U) subset.eq G(U)$. This shows $s in Im(phi)$, hence $Im(phi)=G$, concluding $phi$ is an epimorphism.

    \ 

  + Consider the exponentiation of sheaf of holomorphic functions $exp:cal(O)->cal(O)^times$ over $CC\\{0}$, notice that on $CC\\{0}$ it's not surjective (check the lecture notes), while as it is an epimorphism as a sheaf morphism, because on any open ball (which automatically doesn't contain 0), a logarithm can be defined using complex analysis.
]

\ 

= D//4
#problem[
  + Let $phi:F->G$ be a morphism of presheaves such that $phi(U):F(U) -> G(U)$ is injective for each $U$. Show that the induced map $phi^Sh: F^Sh -> G^Sh$ of associated sheaves is injective.
  + Use part (a) to show that if $phi:F->G$ is a morphism of sheaves, then $Im(phi)$ can be naturally identified with a subsheaf of $G$.
][
  + It suffices to show that all the morphisms on the stalks $phi_x: F_x -> G_x$ is injective. Yet, this is true based on the fact that direct limit (over the same direct system) preserves exact sequences. Which, in articular if all $phi(U)$ is injective, any $phi_x$ is injective.

    As a result, the collection of maps for disjoint union $union.sq phi_x:union.sq.big_(x in U)F_x -> union.sq.big_(x in U)G_x$ is always injective (since injective on each disjoint part).

    \ 

    Now, if considder the morphism $phi^Sh:F^Sh -> G^Sh$, if consider $phi^Sh (U):F^Sh (U) -> G^Sh (U)$ by $phi^Sh (U)(s) = union.sq phi_x compose s$ (where $s:U -> union.sq.big_(x in U)F_x$ is a function). Then, one has $phi^Sh (U)(s) = phi^Sh (U)(t)$ iff $s=t$ (since as set map, this is $union.sq phi_x compose s = union.sq phi_x compose t$, then with injectivity of $union.sq phi_x$, this enforces $s=t$). So, $phi^Sh(U)$ is injective for all open subset $U subset.eq X$, showing $phi^Sh$ is injective as a morphism of sheaves.

    \ 

    \ 

  + Given $phi:F->G$ as a morphism of sheaves, then the morphism of presheaves $im(phi):I -> G$ has $im(phi)(U):I(U) arrow.hook G(U)$ being injective for all open subset $U subset.eq X$ (where $I(U)$ is the set theoretic image of $phi(U)$, so $I$ is a presheaf). As a result, part (a) has that its sheafification $im(phi)^Sh (U): I^Sh (U) -> G^Sh (U) = G(U)$ being injective for every $U subset.eq X$ open.

    Here, we denote $Im(phi) := im(phi)^Sh$ (the sheafification of the presheaf of image), hence one has $Im(phi)$ (the image sheaf) being identified as a subsheaf of $G$.
]

\

= D//5
#problem[
  Show that a morphism of sheaves is an isomorphism iff it is both injective and surjective.
][
  We know that $phi:F->G$ a morphism of sheaf is an isomorphism $<==>$ all maps on stalks $phi_x:F_x->G_x$ is an isomorphism, while $phi$ is injective $<==>$ all $phi_x$ is injective, and $phi$ is surjective/epimorphism $<==>$ all $phi_x$ is surjective.

  So, we concluded that $phi$ is an isomorphism $==>$ all $phi_x$ is an isomorphism $==>$ $phi$ is both injective and surjective; conversely, if $phi$ is both injective and surjective, all $phi_x$ is an isomorphism, hence $phi$ itself is.
]

\

= D //6
#problem[
  + Let $F'$ be a subsheaf of a sheaf $F$. Show that the natural map of $F$ to the quotient sheaf $F\/F'$ is surjective, and has kernel $F'$. Thus there is an exact sequence (of sheaves)
    $ 0->F'->F->F\/F'->0. $
  + Conversely, if $0->F'->F->F''->0$ is an exact sequence, show that $F'$ is isomorphic to a subsheaf of $F$, and that $F''$ is isomorphic to the quotient of $F$ by this subsheaf.
][
  + Let $F->>^q C$ be the presheaf-theoretic quotient, hence there is an exact sequence of presheaves $0->F'->^iota F->^q C->0$, inducing exact sequence on stalks $0->F'_x->F_x->C_x->0$ for all $x in X$ (remark: Direct limit of presheaves preserve exactness).

    Now, since the quotient sheaf $F\/F':= C^Sh$ (sheafification of quotient presheaf), we see it induces the following:
    #set align(center)
    #diagram($
               0 edge(->) & F' edge(->, script(iota)) & F edge("dr",->, script(q^(Sh)), #right) edge(->, script(q)) & C edge("d",->, script(phi)) edge(->) & 0\
               &&& F\/F' edge(->) & 0.
             $)
    #set align(left)
    Since $phi$ induces isomorphism on stalk, on the stalk we see that
    #set align(center)
    #diagram($
               0 edge(->) & F'_x edge(->, script(iota_x)) & F_x edge("dr",->, script(q^(Sh)_x), #right) edge(->, script(q_x)) & C_x edge("d","hook->>", script(phi_x)) edge(->) & 0\
               &&& (F\/F')_x edge(->) & 0,
             $)
    #set align(left)
    has the sequence $0-> F'_x->^(iota_x)F_x ->^(q^Sh_x)(F\/F')_x->0$ being exact for all $x$, hence $0->F'->F->F\/F'->0$ is an exact sequence of sheaves.

    \

  + If $0->F'->F->F''->0$ is exact as sheaves, we see $F' arrow.hook F$ is injective on every level, in particular $F'$ is a subsheaf of $F$. Now, we use the universality of quotient: Since $F'->F->F''$ is $0$ (by checking it equals to $0$ on all the stalk), hence the quotient universality shows there exists a unique morphism $F\/F'-> F''$ as follows:
    #set align(center)
    #diagram($
               F'edge(->) & F edge(->) edge("dr",->) & F\/F' edge("d","..>", script(exists !), #left)\
              && F''.
             $)
    #set align(left)
    Now, transfer to the stalk at each $x in X$, we see the following two are both exact:
    #set align(center)
    #diagram($
               0 edge(->) & F'_x edge(->) & F_x edge(->) edge("dr",->) & (F\/F')_x edge("d","..>", script(exists !), #left) edge(->) & 0\
              &&& F''_x edge(->) & 0.
             $)
    #set align(left)
    In particular, the induced morphism $F\/F'->F''$ is an isomorphism on each stalk, hence an isomorphism.

    \ 

    Remark: This part uses the fact that exactness is the same as checking on each stalk.
]

\ 

= D //7
#problem[
  Let $phi:F->G$ be a morphism of sheaves.
  + Show that $Im(phi)tilde.equiv F\/Ker(phi)$.
  + Show that $Cok(phi)tilde.equiv G\/Im(phi)$.
][
  + By definition, we have an exact sequence of presheaves $0-> Ker(phi)->F->im(phi)->0$, sheafification provides the exact sequence of sheaves $0->Ker(phi)->F->Im(phi)->0$, so the previous exercise provides $Im(phi)tilde.equiv F\/Ker(phi)$.

    \

  + We also have an exact sequence of presheaves $0->im(phi)->G->coker(phi)->0$ (which is exact on each stalk). Which, after sheafification we see $0->Im(phi)->G->Cok(phi)->0$ is still exact (by using the fact sheafification preserves stalks and morphism between stalks). This checks that $Cok(phi)tilde.equiv G\/Im(phi)$ again by the previous exercise.
]

\ 

= D //8
#problem[
  For any open subset $U subset.eq X$, show that the section functor $Gamma(U,-):Sh(X)->Ab$ for $U subset.eq X$ open is left exact. (Remark: it need not be exact, for instance exponential exact sequence fails).
][
  Let $0->F'->F->F''$ be an exact sequence of sheaves, we see $Ker(F->F'')=Im(F'->F)$, and by monic property of $F'->F$, we see $Im(F'->F) = F'$ as sheaves. Hence, $0->F'(U)->F(U)->F''(U)$ is exact, because $ker(F(U)->F''(U))=Ker(F->F'')(U) = Im(F'->F)(U) = im(F'(U)->F(U))$ by injectivity, showing $0->F'(U)->F(U)->F''(U)$ exact (and of course $F'(U)->F(U)$ is injective by sheaf property).
]

\

= D //9
#problem[
  Let $F$ and $G$ be sheaves on $X$. Show that the presheaf $(F plus.o G)(U):= F(U) plus.o G(U)$ is a sheaf. Sow that it plays the role of direct sum and direct product in the category of sheaves of abelian groups on $X$.
][
  We already know $F plus.o G$ as a presheaf satisfies the universality of biproduct in $PreSh(X)$. Which, for all sheaf $H$ with two morphisms $H->F$ and $H->G$ (resp., all sheaf $H'$ with two morphisms $F->H'$ and $G->H'$), there are unique morphisms satisfying the following diagrams:
  #set align(center)
  #diagram($
             & H edge("dl",->)edge("dr",->)edge("d","..>", script(exists !)) &&& F edge("hook->", script(iota_1)) edge("dr",->) & F plus.o G edge("d","..>", script(exists !)) & G edge("l","hook->", script(iota_2)) edge("dl",->)\
             F & F plus.o G edge("l",->, script(p_1))edge(->>, script(p_2)) & G, &&& H'.
           $)
  #set align(left)
  Hence, if $F plus.o G$ is a sheaf, it automatically satisfies the same diagram in $Sh(X)$ (as it's a full subcategory), hence satisfies the universality of a biproduct.

  \ 

  Let $U = union.big_i U_i$ be an open cover of the open subset $U$.
  
  Suppose $(s,t) in F(U) plus.o G(U)$ satisfies $(s,t)|_(U_i) = (s|_(U_i),t|_(U_i))=0$ for all $i$, then each coordinate shows $s|_(U_i)=0$ and $t|_(U_i)=0$ for all $i$, hence showing $s = 0 in F(U)$ and $t=0 in G(U)$ by separation axiom on $F,G$. So, $(s,t)=0$, showing $F plus.o G$ satisfies the separation axiom.

  Now, suppose the collection $(s_i,t_i) in F(U_i) plus.o G(U_i)$ mutually agree on their intersection, i.e.
  $ ((s_i)|_(U_i sect U_j),(t_i)|_(U_i sect U_j))=(s_i,t_i)|_(U_i sect U_J)=(s_j,t_j)|_(U_i sect U_j)=((s_j)|_(U_i sect U_j), (t_j)|_(U_i sect U_j)), $then the collection $s_i in F(U_i)$ and $t_i in G(U_i)$ can glue together as $s in F(U)$ and $t in G(U)$ by gluing axiom applied to $F,G$. One then check directly that $(s,t) in F(U) plus.o G(U)$ satisfies
  $ (s,t)|_(U_i)= (s|_(U_i),t|_(U_i)) = (s_i,t_i) in F(U_i)plus.o G(U_i), $
  for all $i$. This shows $F plus.o G$ satisfies the gluing axiom.
]

\ 

= D //10
#problem[
  Let ${F_i}$ be a direct system of sheaves and morphisms on $X$ (canonically there is a presheaf $(colim_i F_i)(U):= colim_i F_i (U)$, and in $PreSh(X)$ it satisfies the universal property of a direct limit). We define the #emph[direct limit] of the system ${F_i}$, denoted by $lim_(->)F_i$, to be the sheaf associated to the presheaf $U mapsto colim_i F_i (U)$. Show that this is a direct limit in $Sh(X)$.
][
  Suppose a sheaf $G$ has morphisms $F_i ->^(mu_i)G$ that forms a cocone, i.e., the following diagram commutes for all $F_i->^(f_(i j))F_j$:
  #set align(center)
  #diagram($
             F_i edge("rr",->, script(f_(i j))) edge("dr",->, script(mu_i), #right) && F_j edge("dl",->, script(mu_i), #left)\
             & G.
           $)
  #set align(left)
  Then, evaluate on each open subset $U subset.eq X$, we see that $mu_i:F_i (U)->G(U)$ forms a cocone also. Hence, by the universality of direct limit in $Ab$, there is a unique morphism $mu:F(U)->G(U)$ such that the following commutes:
  #set align(center)
  #diagram($
             F_i (U) edge("ddr",->, script(mu_i), #right, bend: #(-20deg)) edge("rr",->, script(f_(i j))) edge("dr",->, script(eta_i), #right) && F_j (U) edge("dl",->, script(eta_i), #left) edge("ddl",->, script(mu_j), bend: #20deg)\
             & colim_i F_i (U) edge("d","..>", script(exists ! mu))\
             & G(U).
           $)
  #set align(left)
  Which, given $V subset.eq U$, one can use the fact that $F_i (U)->F_i (V)->G(V)$ induces $G(V)$ as a cocone of ${F_i (U)}$ to show that the following diagram commutes:
  #set align(center)
  #diagram($
             colim_i F_i (U) edge("d",->) edge(->, script(mu)) & G(U) edge("d",->)\
             colim_i F_i (V) edge(->, script(mu), #right) & G(V).
           $)
  #set align(left)
  Here, the veticals are restriction maps. This is because they both satisfies the commutative diagram when placing at the position of the unique morphism:
  #set align(center)
  #diagram($
             F_i (U) edge("ddr",->, #right, bend: #(-20deg)) edge("rr",->, script(f_(i j))) edge("dr",->, script(eta_i), #right) && F_j (U) edge("dl",->, script(eta_i), #left) edge("ddl",->, bend: #20deg)\
             & colim_i F_i (U) edge("d","..>", script(exists ! ))\
             & G(V).
           $)
  #set align(left)
  So, this verifies that the presheaf colimit $colim_i F_i$ is indeed the direct limit as presheaf. Now, apply sheafification, $lim_(->)F_i := (colim_i F_i)^Sh$ satisfies the following diagram for all $F_i ->^(f_(i j)) F_j$:
  #set align(center)
  #diagram($
             F_i edge("dddr",->, script(mu_i), #right, bend: #(-40deg)) edge("rr",->, script(f_(i j))) edge("dr",->, script(eta_i), #right) && F_j edge("dl",->, script(eta_i), #left) edge("dddl",->, script(mu_j), bend: #40deg)\
             & colim_i F_i edge("d","->", script(phi)) edge("dd","..>", script(exists ! mu), bend: #40deg) \
             & lim_(->)F_i edge("d",->, script(mu^Sh), #right)\
             & G.
           $)
  #set align(left)
  Which, one directly check that $mu^Sh$ must be unique due the the uniqueness of $mu$ and the adjunction of forgetful functor and sheafification. Hence, we see that $lim_(->)F_i$ with the collection of morphisms $F_i->^(eta_i)colim_i F_i ->^phi lim_(->)F_i$ forms a universal cocone in $Sh(X)$, which is the direct limit in $Sh(X).$
]

\ 

= D //11
#problem[
  Show that if $X$ is a Noetherian topological space (equivalently, all open subsets are quasi-compact), show that the direct limit presheaf is already a sheaf. Or, $Gamma(U, lim_(->)F_i) tilde.equiv lim_(->)Gamma(U,F_i)$.
][
  We fix $U = union.big_i U_i$, and let $U = union.big_(j=1)^n U_(i_j)$ be a finite subcover. We also denote $F:= colim_ell F_ell$ as the presheaf theoretic direct limit.
  
  \

  #text(weight: "bold")[I. Separation Axiom:]

  Suppose $s in F(U) = colim_ell F_ell (U)$ satisfies $s|_(U_i)=0 in F(U_i)$ for all $i$. Then, for each sub-index $j$ (for $i_j$), choose a representative $s^(k_j) in F_(k_j)(U)$, notice that each $s^(k_j)|_(U_(i_j))=0$ (because $F_(k_j)(U_(i_j))arrow.hook colim_ell F_ell (U_(i_j))$ is injective, and $s^(k_j)|_(U_(i_j))mapsto s|_(U_(i_j))=0$). Which, we can choose $k$ large enough, so that each $F_(k_j)->F_k$ and $f_(k_j k)(s^(k_j))=s^k in F_k (U)$ for a fixed $s^k$ (as they're all representatives of $s$). Then, because $F_k (U_i) arrow.hook colim_i F_i (U_i)$, and we see that $s^k|_(U_i) mapsto s|_(U_i)=0$ by the fact that $s^k$ is also a representative of $s$, we see $s^k|_(U_i)=0$, and apply the separation axiom to $F_k$ we see $s^k = 0 in F_k (U)$.

  Finally, since $F_k (U) arrow.hook colim_i F_i (U)$ satisfies $s^k mapsto s$, we see $s = 0$ also.

  \ 

  #text(weight: "bold")[II. Gluing Axiom:]

  Now, let $t_i in colim_ell F_ell (U_i)$ be a collection that agrees on mutual intersection. In particular, ${t_(i_j)}_(j=1)^n$ is a collection that agrees on mutual intersection. Using similar process, choose $k$ large enough so that $F_k$ contains a collection of representatives, say $t^k_j in F_k (U_(i_j))$ as a representative of $t_(i_j)$. Now, since $t_(i_j)=t_(i_p)$ on $U_(i_j) sect U_(i_p)$, we see that $t^k_j$ and $t^k_p$ are equivalent once restricted to $U_(i_j) sect U_(i_p)$ (as both are representatives of $t_(i_j)=t_(i_p)$ on the intersection), so shift $k$ to an even larger index, can guarantee that $t^k_j = t^k_p$ on $U_(i_j) sect U_(i_p)$ (because $j$ is finite we can do so). This guarantees the ${t^k_j}_(j=1)^n$ to glue into a section $t in F_k (U)$.

  Now, we claim that $t$ under the map $F_k (U) -> colim_ell F_ell (U)$ is a gluing of all $t_i$: We already know that when view $t$ as an element of the colimit, we have $t|_(U_(i_j)) = t_(i_j)$ by our construction. Now, for each arbitrary $U_ell = union.big_(j=1)^n (U_ell sect U_(i_j))$, we see that on each $W=U_ell sect U_(i_j)$:
  $ t_ell |_(W) = t_(i_j)|_W = (t|_(U_i_j))|_W = t|_W. $
  This shows that $t|_(U_ell)$ and $t_ell$ have the same restriction onto every $U_ell sect U_(i_j)$ (which forms an open cover of $U_ell$), so by the separation axiom (already verified) they must equal.
]

\ 

= D //12
#problem[
  Let ${F_i}$ be an inverse system of sheaves on $X$ (which has a presheaf theoretic inverse limit $U mapsto lim_i F_i (U)$, denoted $lim_i F_i$). Show that $lim_i F_i$ is a sheaf, and show that it has the universal property of an inverse limit in $Sh(X)$.
][
  There is a shortcut: We know $Sh(X)$ is closed under product and kernel, realize it (a categorical limit) as a kernel of two product morphisms, we can see it is a sheaf.

  \ 

  To do it more concretely, we'll skip the universality (as similar to the biproduct, check the universality as presheaf suffices once we know it's a sheaf).

  we know $lim_i F_i (U) arrow.hook product_i F_i (U)$ as a collection $(t_i)_i$ such that if there is a morphism $F_i ->^(f_(i j))F_j$, then $f_(i j)(t_i)=t_j$. Now, let $U = union.big_ell U_ell$.

  \ 

  #text(weight: "bold")[I. Separation Axiom:]

  If $(t_i)_i |_(U_ell) = (t_i |_(U_ell))_i = 0 in lim_i F_i (U)$ (or, in $product_i F_i (U)$), then we see each $t_i$ satisfies $t_i|_(U_ell)=0$ for all $ell$, hence by the separation axiom on $F_i$ we see each $t_i = 0$, or $(t_i)_i=0$.

  \ 

  #text(weight: "bold")[II. Gluing Axiom:]

  Suppose $(t^ell_i)_i in lim_i F_i (U_ell)$ agrees on the intersection, we see that they glue together to $(t_i)_i in product_i F_i (U)$. Now, we claim $(t_i)_i in lim_i F_i (U)$: Suppose $F_i ->^(f_(i j))F_j$, then we see that after restriction onto each $U_ell$, it satisfies the following:
  $ f_(i j)(t_i)|_(U_ell) = f_(i j)((t_i)|_(U_ell)) = f_(i j)(t^ell_i) = t^ell_j = (t_j)|_(U_ell). $
  This uses the fact that each $(t^ell_i)_i$ is in the inverse limit. As a result, we see $f_(i j)(t_i)$ and $t_j$ agrees on each restriction, hence they must agree by the separation axiom proved above. So, $(t_i)_i in lim_i F_i (U)$.
]

\ 

= D//13
#problem[Espace Etale (check the phone's album for proof)][]

\ 

= D //14
#problem[
  Let $F$ be a sheaf on $X$, and let $s in F(U)$ be a section over an open set $U$. The #emph[support of $s$]
, denoted $Supp s$, is defined to be ${p in U | s_p != 0}$, where $s_p$ denotes the germ of $s$ in the stalk $F_p$. Show that $Supp s$ is a closed subset of $U$. We define the #emph[support of $F$], $Supp F$, to be ${p in X | F_p != 0}$. 

#text(weight: "bold")[Remark:] $Supp F$ need not be closed.
][
  We'd like to show $U\\Supp s$ is open. Indeed, all point $y in U\\Supp s$ satisfies $s_y = 0$. Hence, there exists a neighborhood $y in V subset.eq U$, such that $s|_V = 0 in F(V)$. As a result, we see all $z in V$ satisfies $s_z = (s|_V)_z = 0$, showing that $z in U\\Supp s$. This proves that $y in V subset.eq U\\Supp s$, showing the openness.
]

\ 

= D //15
#problem[
  Let $F,G$ be sheaves (of abelian groups) on $X$. For any open set $U subset.eq X$, show that $U mapsto Hom_(Sh(X))(F|_U, G|_U)$ defines a sheaf (of abelian groups). It is called the #emph[sheaf of local morphisms] of $F$ into $G$, or "sheaf hom" for short, and is denoted $cal(Hom)(F,G)$.
][
  Given $V subset.eq U$, and if $phi:F|_U -> G|_U$ is a morphism of sheaf (or, it's a collection of natural transformations ${phi_W:F(W)->G(W)}_(W subset.eq U)$), then restricting it to be the subcollection on the open subsets $W subset.eq V subset.eq U$, it forms a natural transformation of $F|_V -> G|_V$. It also satisfies the descent condition (as we require all of them to be restrictions from the same natural transformation), hence defines a presheaf.

  Now, fix $U = union.big_i U_i$.

  \ 

  #text(weight: "bold")[I. Separation Axiom:]

  Suppose $phi:F|_U -> G|_U$ restricts to $0$ on each $U_i$, then we see that when viewing $G(V)$ as equalizer $0->G(V) -> product_i G(V sect U_i) -> product_(i,j)G(V sect U_i sect U_j)$ (where the last arrow is the difference of the two restriction morphisms, and $V = union.big_i V sect U_i subset.eq U$), then we see $phi_V: F(V)->G(V)$ is the unique morphism below using the universality:
  #set align(center)
  #diagram($
             0 edge(->) & F(V) edge("d","..>", script(exists !), #right) edge(->) & product_i F(V sect U_i) edge(->) edge("d",->, script(product phi_(V sect U_i))) & product_(i,j)F(V sect U_i sect U_j) edge("d",->, script(product phi_(V sect U_i sect U_j)))\ 
             0 edge(->) & G(V) edge(->) & product_i G(V sect U_i) edge(->) & product_(i,j)G(V sect U_i sect U_j).
           $)
  #set align(left)
  But, since each $phi|_(U_i)=0$ by assumption, we see each $phi_(V sect U_i), phi_(V sect U_i sect U_j)=0$, so the unique morphism can be chosen as $0$, showing $phi_V = 0$. So, $phi$ is the zero morphism on each level, hence $phi=0$.

  \ 

  #text(weight: "bold")[II. Gluing Axiom:]

  Let $phi_i:F|_(U_i)->G|_(U_i)$ be the morphisms that agree on all mutual intersection. Then, for all $V = union.big_i V sect U_i subset.eq U$, we can again use the above equalizing diagram to define $phi_V:F(V)->G(V)$ as the unique morphism induced by the universality: 
  #set align(center)
  #diagram($
             0 edge(->) & F(V) edge("d","..>", script(exists !), #right) edge(->) & product_i F(V sect U_i) edge(->) edge("d",->, script(product (phi_i)_(V sect U_i))) & product_(i,j)F(V sect U_i sect U_j) edge("d",->, script(product (phi_i)_(V sect U_i sect U_j)))\ 
             0 edge(->) & G(V) edge(->) & product_i G(V sect U_i) edge(->) & product_(i,j)G(V sect U_i sect U_j).
           $)
  #set align(left)
  Note that the right most product map can be swapped by $phi_j$ using the assumption. In particular, if $V subset.eq U_i$, the equalizing condition guarantees $phi_V = (phi_i)_V$.

  Now, to show that the new $phi:F|_U->G|_U$ forms a natural transformation, we use the fact that if $V subset.eq W$, then $F(W) -> F(V) -> G(V)$ and $F(W) -> G(W) -> G(V)$ both equalizes $G(V sect U_i)-> product_(i,j)G(V sect U_i sect U_j)$, then use the universality of $G(V)$ to guarantee the two agree. So, gluing also makes sense.
]

\ 

= D //16
#problem[
  A sheaf $F$ is #emph[flasque] if every restriction map is surjective.
  + Show that a constant sheaf on an irreducible space is flasque.
  + If $0->F'->F->F''->0$ is an exact sequence of sheaves, and if $F'$ is flasque, then $0->F'(U)->F(U)->F''(U)->0$ of abelian groups is also exact.
  + If $0->F'->F->F''->0$ is an exact sequence of sheaves, and if $F'$ and $F$ are flasque, the $F''$ is flasque.
  + If $f:X->Y$ is a continuous map, and if $F$ is a flasque sheaf on $X$, then $f_* F$ is a flasque sheaf on $Y$.
  + Let $F$ be any sheaf on $X$. We define a new sheaf $G$, called the #emph[sheaf of discontinuous sections of $F$] as follows. For each open set $U subset.eq X$, $G(U)$ is the set of maps $s:U->union.sq.big_(p in U)F_p$ such that for each $p in U$, $s(p) in F_p$. Show that $G$ is a flasque sheaf, and that there is a natural monomorphism $F arrow.hook G$. 

  #text(weight: "bold")[Remark:] Part (b) shows that a flasque resolution of a flasque sheaf remains exact under global section; part (e) shows there are enough flasque sheaves to form flasque resolutions in $Sh(X)$.
][
  + Suppose $cal(A)$ is a constant sheaf of abelian group $A$, then on each nonempty open subset $U subset.eq X$, because it is irreducible, it's connected. Hence, $cal(A)(U) = Top(U,A) tilde.equiv A$ (with $A$ having discrete topology), showing all restriction maps are identity, hence flasque.

    \

  + Suppose $F'$ is flasque. We already know $0->F'(U)->F(U)->F''(U)$ is exact regardless, hence it suffices to show the surjectivity of $F(U) -> F''(U)$. For this, unfortunately we require Zorn's lemma, as we need to claim certain gluing exists, and it can be over arbitrary index.

    Fix $s in F''(U)$, we know surjectivity is equivalent to an open cover $U = union.big_(i in I) U_i$ and $t_i in F(U_i)$, such that under each map $F(U_i)->F''(U_i)$, we have $t_i mapsto s|_(U_i)$.

    \

    Now, we claim the following:

    #lemma[
      If the covering $U_i$ is finite, then the $t_i$'s can be chosen so they can glue together.
    ][
      This uses induction. We first take the case of $n=2$. Suppose $t_1 mapsto s|_(U_1)$ and $t_2 mapsto s|_(U_2)$, then notice that on $W = U_1 sect U_2$, we have $(t_1|_W - t_2|_W) mapsto ((s|_(U_1))|_W - (s|_(U_2))|_W) = (s|_W-s|_W)= 0 in F''(W)$, so $t_1|_W-t_2|_W in F'(W)$ (this is because the sequence $0->F'(W)->F(W)->F''(W)$ is exact).

      Now, since $F'$ is flasque, then there exists $v in F'(U_2)$ such that under $F'(U_2)->>F'(W)$, we have $v mapsto (t_1|_W-t_2|_W)$. Then, consider the collection $t_1 in F(U_1)$ and $t_2+v in F(U_2)$. On the intersection $W$, we see
      $ t_1|_W - (t_2+v)|_W = (t_1|_W-t_2|_W)-v|_W = 0 in F(W). $
      On the other hand, under the maps $F(U_i)->F''(U_i)$, we have $t_1 mapsto s|_(U_1)$ and $(t_2+v)mapsto s|_(U_2)$ (because $v$ is in the kernel of the map for $i=2$). Hence, we see that $t_1,t_2$ can be modified so that they glue, moreover their gluing $t in F(U)$ satisfies $t mapsto s$ under the map $F(U)->F''(U)$, because $t|_(U_i) = t_i mapsto s|_(U_i)$ for each $i$.

      \ 

      Now, suppose such choice is possible for all $k<n$. If for the case of $n$, modify the $t_1,...,t_(n-1)$ so that they glue together, then it reduces to the case of $t in F(U_1 union...union U_(n-1))$ (with $t|_(U_i)=t_i$) and $t_n in F(U_n)$, hence reduces to the case of $n=2$.
    ] 

    \ 

    Then, consider $Gamma := {(t_i)_(i in J)}$, which is a sequence with sub-index set $J subset.eq I$, each $i in J$ satisfies $t_i in F(U_i)$, the $(t_i)_(i in J)$ glues together, and each $t_i mapsto s|_(U_i)$ under the morphism $F(U_i)->F''(U_i)$. The above lemma (actually, only needs the $n=2$ case) shows that $Gamma$ is nonempty.

    Notice it has a POset structure: We say $(t_i)_(i in J)<= (t'_i)_(i in J')$ iff $J subset.eq J'$ and $t_i = t'_i$ for all $i in J$. Now, if $alpha in Phi$ defines a chain of elements $(t^alpha_i)_(i in J_alpha) in Gamma$ (that means, all $alpha,beta in Phi$ is comparable, say $(t^alpha_i)_(i in J_alpha)<=(t^beta_i)_(i in J_beta)$). Then, let $J := union.big_alpha J_alpha$ as a sub-index set of $I$, and define $(t_i)_(i in J)$ by $t_i := t^alpha_i$ if $i in J_alpha$. If $i in J_alpha subset.eq J_beta$, we know $t^beta_i = t^alpha_i$, so this choice is well-defined. We claim that it forms an upper bound of the chain $Phi$ in $Gamma$:
    - For each $i in J_alpha subset.eq J$, we know $t_i = t^alpha_i mapsto s|_(U_i)$.
    - For each $i in J_alpha$ and $j in J_beta$, WLOG, say $alpha<=beta$, then $i,j in J_beta$. Which, we know $t_i = t^beta_i$ and $t_j = t^beta_j$ agrees on the intersection (as for $J_beta$ it satisfies this property). Hence, they also glue.

    So, we see $(t_i)_(i in J) in Gamma$, and it's clearly an upper bound for all $(t^alpha_i)_(i in J_alpha)$. Hence, by Zorn's Lemma, $Gamma$ has a maximal element, say we still use $J$. We claim that $J = I$, showing they glue to an element in $F(U)$.

    \ 

    Suppose the contrary that $J lt.neq I$, fix $ell in I\\J$ and pick a section $t_ell in F(U_ell)$ that maps over to $s|_(U_ell)$. Then, since $(t_i)_(i in J)$ glues to $t in F(union.big_(i in J)U_i)$, it reduces to the Lemma's $n=2$ case with $t in F(union.big_(i in J)U_i)$ and $t_ell in F(U_ell)$, which one can modify $t_ell$ to glue it with $t$. But then, for $J' = J union {ell}$, we see $(t_i)_(i in J')$ is strictly larger than $(t_i)_(i in J)$, contradicting the maximality. Hence, $J=I$ must be enforced.

    \ 

    This shows that we can in fact choose $t_i in F(U_i)$, such that they glue to $t in F(U)$. As a result, $t mapsto s$ under the map $F(U)->F''(U)$, because $t|_(U_i) = t_i mapsto s|_(U_i)$ for all $i$. So, the map $F(U)->F''(U)$ is surjective.

    \ 

    \ 

  + If $0->F'->F->F''->0$ is exact, and $F',F$ are flasque, we know that evaluating at each open subset remains exact. Hence, we have the following commutative diagram for all $V subset.eq U$:
    #set align(center)
    #diagram($
               0 edge(->) & F'(U) edge("d",->>) edge(->) & F(U) edge("d",->>) edge(->>) & F''(U) edge(->) edge("d",->) & 0\
               0 edge(->) & F'(V)  edge(->) & F(V) edge(->>) & F''(V) edge(->) & 0.
             $)
    #set align(left)
    Which, we see $F(U) ->> F(V) ->> F''(V)$ is surjective, showing $F(U)->>F''(U)->F''(V)$ is surjective, which enforces $F''(U)->F''(V)$ to be surjective. This proves that $F''$ is flasque.

    \ 

  + Given $f:X->Y$ continuous and $F$ is flasque on $X$. Then, given $V subset.eq U$ on $Y$, we see $f^(-1)(V) subset.eq f^(-1)(U)$ on $X$. So, the following map
    $ f_* F(U) = F(f^(-1)(U))->> F(f^(-1)(V)) = f_* F(V), $
    is surjective, showing $f_* F$ is flasque.

    \ 

  + It's natural that $F arrow.hook G$, because $F$ is a sheaf, so $F tilde.equiv F^Sh$, and $F^Sh arrow.hook G$ (because $F^Sh$ are special sections, which are "continuous"/"locally constant"). So, it suffices to show that $G$ is flasque.

    Since it's a special type of set function by restricting domain/codomain as its restriction map, it's automatically a sheaf of set; it's a sheaf of abelian group, because addition in each output doesn't get affected by restriction, hence it's a sheaf of abelian group. Finally, it's flasque because if $V subset.eq U$ and $s:V->union.sq.big_(p in V)F_p$ is an arbitrary section, then $overline(s):U->union.sq.big_(p in U)F_p$ by 
    $ overline(s)(p) = cases(
      s(p) quad & p in V,
      0 quad & p in.not V
    ), $
    defines a section $overline(s) in G(U)$, and $overline(s)|_V = s$ by construction. So, the restriction map $G(U)->>G(V)$ is surjective.
]

\ 

= D //17
#problem[
  Let $X$ be a topological space, let $p$ be a point, and let $A$ be an abelian group. Define a sheaf $i_p (A)$ on $X$ as follows: 
  $ i_p (A)(U) = cases(
    A quad & p in U,
    0 & "otherwise"
  ). $
  Verify that the stalk of $i_p (A)$ is $A$ at every point $q in overline({p})$, and $0$ elsewhere, where $overline({p})$ denotes the closure of the set consisting of the point $p$. (So it's named #emph[skyscraper sheaf]).

  Show that this sheaf could also be described as $i_* cal(A)$, where $cal(A)$ denotes the constant sheaf of $A$ on the closed subspace $overline({p})$, and $i:overline({p})->X$ is the inclusion.
][
  We first show the agreement. For each open set $U subset.eq X$, suppose $p in U$, then we see $i_* cal(A)(U) = cal(A) (i^(-1)(U)) = A$ (because $overline({p})$ is irreducible, so any nonempty open set is connected). On the other hand, if $p in.not U$, then $i_* cal(A) (U)=cal(A) (i^(-1)(U)) = cal(A)(emptyset)=0$. This shows the agreement.

  \ 

  Now, about the stalk, for any point $q in overline({p})$, all of its neighborhood $q in U subset.eq X$ must satisfy $p in U$ (because $q$ is in the closure of ${p}$, all neighborhood intersects it). As a result, $(i_p (A))_q = colim_(U in.rev q)i_p (A)(U) = colim_(U in.rev q)A = A$. Conversely, for any $q in.not overline({p})$, take $U:= X\\overline({p})$ (which is a neighborhood of $q$), we see that for any open neighborhood $q in V subset.eq X$, it restricts to $V sect U$ that doesn't contain $p$ (as $p in.not U$), so $i_p (A)(V sect U)=0$, showing $0$ is cofinal in $colim_(V in.rev q)i_p (A)(U)$, so the direct limit is $0$. 
]

\

= D//18
#problem[
  Let $f:X->Y$ be a continuous map of topological spaces. Show that for any sheaf $F$ on $X$ there is a natural map $f^(-1)f_* F->F$, and for any sheaf $G$ on $Y$ there is a natural map $G->f_* f^(-1)G$. Use these maps to show that there is a natural bijection of sets, for any sheaves $F$ on $X$ and $G$ on $Y$,
  $ Hom_(Sh(X)) (f^(-1)G,F)=Hom_(Sh(Y)) (G,f_* F). $
  Hence $f^(-1) tack.l f_*$ is an adjoint pair.
][
  Throughout this, we'll construct the case for the inverse image presheaf (instead of the sheafified version), as it is more natural.

  \ 

  #text(weight: "bold")[I. Natural Map on $X$:]

  For each open subset $U subset.eq X$, notice that $f^(-1)_("pre")f_* F$ in presheaf version has the following description:
  $ f^(-1)_("pre")f_* F(U) := colim_(V supset.eq f(U))f_* F(V) = colim_(V supset.eq f(U))F(f^(-1)(V)). $
  Which, since $V supset.eq f^(-1)(U)$ implies $f^(-1)(V) supset.eq U$, then there is a natural restriction map $F(f^(-1)(V))-> F(U)$; moreover, it preserves the direct system structure, as if $V supset.eq V' supset.eq f(U)$ (implies $f^(-1)(V) supset.eq f^(-1)(V') supset.eq U$), then $F(f^(-1)(V))->F(U) = F(f^(-1)(V))->F(f^(-1)(V'))->F(U)$. Hence, it factors to a unique map $f^(-1)_("pre")f_* F(U) -> F(U)$.

  It's a routine check that this defines a map of presheaf $f^(-1)_("pre")f_* F->F$, using the fact that if $U supset.eq U'$, then for any $V supset.eq f(U)$ it naturally contains $f(U('))$ also. Hence, the following diagram commutes:
  #set align(center)
  #diagram($
             F(f^(-1)(V)) edge(->) edge("d",->) & F(U) edge("d",->)\
             F(f^(-1)(V)) edge(->) & F(U').
           $)
  #set align(left)
  Which, the top $V$ takes direct limit over $V supset.eq f(U)$ and the bottom $V$ takes direct limit over $V supset.eq f(U')$, we get the desired commutativity and hence a map $phi:f^(-1)_("pre")f_* F->F$. Finally, sheafify this map to get the sheaf version $phi^Sh:f^(-1)f_* F->F$.

  \ 

  #text(weight: "bold")[II. Natural Map on $Y$:]

  For all $U subset.eq Y$ open, notice that $f_* f^(-1)_("pre")G$ in presheaf version has the following description:
  $ f_* f^(-1)_("pre")G(U) = f^(-1)_("pre")G(f^(-1)(U)) = colim_(V supset.eq f(f^(-1)(U)) G(V). $
  Which, since $U supset.eq f(f^(-1)(U))$, there is a natural map $G(U) -> f_* f^(-1)_("pre")G(U)$ via inclusion. One again can check that this induces a map $psi:G->f_* f^(-1)_("pre")G$. Then, compose with $f_* alpha$ (where $alpha:f^(-1)_("pre")G->f^(-1)G$ is the sheafification map), (with an abuse of notation on $Sh$) we get $psi^Sh:G->f_* f^(-1)G$.

  \ 

  #text(weight: "bold")[III. Map between homsets:]

  First, we define $Phi:Hom_(Sh(X))(f^(-1)G,F)-> Hom_(Sh(Y))(G,f_* F)$ by
  $ Phi(f^(-1)G->^h F):= G->^(psi^Sh)f_* f^(-1)G ->^(f_* h)f_* F. $
  On the other hand, we also define $Hom_(Sh(X))(f^(-1)G,F)<- Hom_(Sh(Y))(G,f_* F):Psi$ by 
  $ Psi(G->^ell f_* F):= f^(-1)G ->^(f^(-1)ell)f^(-1)f_* F ->^(phi^Sh)F. $
  Now, it's a looooong tedious check that they're mutual inverses of each other.

  + $Psi Phi (f^(-1)G->^h F) = f^(-1)G->^(f^(-1)psi^Sh)f^(-1)f_*f^(-1)G->^(f^(-1)f_* h)f^(-1)f_* F ->^(phi^(Sh)) F$. Which, we'll read off the computation by viewing $h$ as a map $h_("pre"):f^(-1)_("pre")G->^alpha f^(-1)G->^h F$ by abusing sheafification's universality. Then, notice the above can be considered as follows:
    $ &f^(-1)_("pre")G->^(f^(-1)_("pre")(psi^Sh)) f^(-1)_("pre")f_*f^(-1)G->^(f^(-1)f_* h)f^(-1)_("pre")f_* F->^(phi)F\
    =& f^(-1)_("pre")G ->^(f^(-1)_("pre") psi)f^(-1)_("pre")f_*f^(-1)_("pre")G ->^(f^(-1)_("pre")f_* alpha)f^(-1)_("pre")f_* f^(-1)G ->^(f^(-1)_("pre")f_* h)f^(-1)_("pre") f_* F->^(phi)F\
    =& f^(-1)_("pre")G->^(f^(-1)_("pre")psi)f^(-1)_("pre")f_* f^(-1)_("pre")G->^(f^(-1)_("pre")f_* h_("pre"))f^(-1)_("pre")f_* F->^phi F. $
    Now, we claim that this map is precisely $h_("pre")$. To do this, we can only run through the definition...which looks like the following for all $U subset.eq X$:
    $ colim_(V supset.eq f(U))G(V)&-> colim_(V supset.eq f(U))f^(-1)_("pre")G(f^(-1)(V))\
    &->^(colim f_* h_("pre"))colim_(V supset.eq f(U))F(f^(-1)(V))\
    &->^(phi) F(U). $
    Which, given any $V supset.eq f(U)$, if include $G(V)$ into the first factor (which is an injection), we see it reduces to the following diagram:                           
    #set align(center)
    #diagram($
               G(V) edge("dd","hook->", script(iota_V), #right) edge("=") & G(V) edge("d","hook->",script(iota_V))\
                & f^(-1)_("pre")G(f^(-1)(V)) edge("d","hook->", script(iota_V)) edge(->, script(h_("pre"))) & F(f^(-1)(V)) edge("d","hook->", script(iota_(f^(-1)(V)))) edge("dr",->, script("res"))\ 
               colim_(V supset.eq f(U))G(V) edge(->) & colim_(V supset.eq f(U))f^(-1)_("pre")G(f^(-1)(V)) edge(->, script(colim f_* h_("pre")), #right) & colim_(V supset.eq f^(-1)(U))F(f^(-1)(V)) edge(->, script(phi), #right) & F(U).
             $)
    #set align(left)
    Which, notice that this agrees with the case of $f^(-1)_("pre")G->^(h_("pre"))F$, because of the following diagram:
    #set align(center)
    #diagram($
               G(V) edge("d","=") edge("hook->", script(iota_V)) & colim_(W supset.eq f(f^(-1)(V))) G(W) = f^(-1)_("pre")G(f^(-1)(V)) edge("d",->, script("res")) edge(->, script(h_("pre"))) & F(f^(-1)(V)) edge("d",->, script("res")) \
               G(V) edge("hook->", script(iota_V), #right) & colim_(W supset.eq f(U))G(W) = f^(-1)_("pre") G(U) edge(->, script(h_("pre")), #right) & F(U).
             $)
    #set align(left)  
    In this diagram, the top part is precisely the map in the previous diagram, while the bottom part is precisely the description for $h_("pre")$ as a map of direct limit's summands, showing that map precisely captures $h_("pre")$.  Hence, we see $Psi Phi(f^(-1)G->^h F)=h$ after sheafification.

    \ 

  + $Phi Psi (G->^ell f_* F) = G->^(psi^Sh)f_* f^(-1)G ->^(f_* f^(-1)ell)f_* f^(-1)f_* F ->^(f_* phi)f_* F$. Which, if using $psi^Sh = f_* alpha compose psi:G->f_* f^(-1)_("pre")G -> f_* f^(-1)G$ and the following diagram:
    #set align(center)
    #diagram($
               f^(-1)_("pre") G edge("d",->, script(alpha)) edge(->,script(f^(-1)_("pre")ell)) & f^(-1)_("pre")f_* F edge("d",->, script(alpha')) edge("dr",->, script(phi))\
               f^(-1)G edge(->, script(f^(-1)ell), #right) & f^(-1)f_* F edge(->, script(phi^Sh), #right) & F
             $)
    #set align(left)
    t can be rewritten as follows:
    $ &G->^(psi^Sh)f_* f^(-1)G ->^(f_* f^(-1)ell)f_* f^(-1)f_* F ->^(f_* phi^Sh)f_* F\
    =&G->^(psi)f_* f^(-1)_("pre")G ->^(f_* alpha)f_* f^(-1)G->^(f_* f^(-1)ell)f_* f^(-1)f_* F->^(f_* phi^Sh)f_* F\
    =& G->^(psi)f_* f^(-1)_("pre")G ->^(f_* f^(-1)_("pre")ell)f_* f^(-1)_("pre") f_* F ->^(f_* alpha') f_* f^(-1)f_* F ->^(f_* phi^Sh) f_* F\
    =& G->^(psi)f_* f^(-1)_("pre")G->^(f_* f^(-1)_("pre")ell)f_* f^(-1)_("pre") f_* F ->^(f_* phi)f_* F. $
    Now, we claim that this map is precisely $ell$. On each open set $U subset.eq Y$, notice it is given as follows:
    #set align(center)
    #diagram($
               G(U) edge("d",->, script(iota_U)) edge(->, script(ell)) & f_* F(U) edge("d",->, script(iota_U)) edge("dr", "=")\
               colim_(V supset.eq f
               (f^(-1)(U)))G(V) edge(->, script(colim ell), #right) & colim_(V supset.eq f(f^(-1)(U)))f_* F(V) edge(->, script(f_* phi), #right) & f_* F(U).
             $)
    #set align(left) 
    So, it indeed agrees with $ell$, showing $Phi Psi(G->^ell f_* F)= G->^ell f_* F$.

  \

  After some long as hell computations, we finally showed that the two maps are mutual inverses...Finally, because the definitions rely on functors (and the maps are using universality of direct limits), it is functorial in both arguments. Hence, it's indeed an adjunction.
] 

\ 

= ND//19
#problem[
  Let $X$ be a topological space, let $Z$ be a closed subset, let $i:Z->X$ be the inclusion, let $U=X\\Z$ be the complementary open subset, and let $j:U->X$ be its inclusion.
  + Let $F$ be a sheaf on $Z$. Show that the stalk $(i_* F)_p$ of the direct image sheaf on $X$ is $F_p$ if $p in Z$, $0$ if $p in.not Z$. Hence we call $i_* F$ the sheaf obtained by extending $F$ by zero outside $Z$. 

    \

  + Now let $F$ be a sheaf on $U$. Let $j_! F$ be the sheaf on $X$ associated to the presheaf $V mapsto F(V)$ if $V subset.eq U$, $V mapsto 0$ otherwise. Show that the stalk $(j_! F)_p$ is equal to $F_p$ if $p in U$, $0$ if $p in.not U$, and show that $j_! F$ is the only sheaf on $X$ which has this property, and whose restriction to $U$ is $F$. We call $j_! F$ the sheaf obtained by #emph[extending $F$ by zero outside $U$].

    \

  + Now let $F$ be a sheaf on $X$. Show that there is an exact sequence of sheaves on $X$,
    $ 0->j_! (F|_U)->F->i_* (F|_Z)->0. $
][
  + For $p in Z$, we have $(i_* F)_p = colim_(X supset.eq U in.rev p)F(U sect Z)$. However, notice that if we take $F_p = colim_(Z supset.eq U' in.rev p)F(U')$, the two are actually isomorphic because the collection ${p in U' subset.eq Z}$ is cofinal in ${U sect Z | p in U subset.eq X}$ (because of what the open subset in $Z$ is defined using intersection). 

    On the other hand, given $p in U$, notice that for any open neighborhood $p in V$, we have $F(V sect Z)=i_* F(V) ->^("res")i_* F(V sect U)= F(V sect U sect Z)=F(emptyset)=0$, hence this implies in the direct system of $(j_* F)_p = colim_(X supset.eq U in.rev p)F(U sect Z)$, $0$ is cofinal, so the direct limit is $0$.

    \

  + For this, we directly calculate the stalk of the presheaf (as sheafification preserves stalk). Let $j_!^("pre")F$ denotes the presheaf version. Then, for any $p in U$, we have $(j_!^("pre")F)_p = colim_(X supset.eq V in.rev p)j_! F(V)$. Which, because all $j_! F(V) -> j_! F(U sect V)=F(U sect V)$, so we see the open subsets in $U$ are cofinal in this direct system, so $(j_!^("pre")F)_p = colim_(U supset.eq V in.rev p)F(V) = F_p$.

    On the other hand, for any $p in.not U$, notice that any open neighborhood $p in V$ satisfies $V subset.eq.not U$, hence $j_! F(V) = 0$. So, we see $colim_(V in.rev p)j_! F(V) = 0$.

    Finally, suppose a sheaf $G$ satisfies $G|_U = F$ and with all of these stalk property, then there exists a canonical morphism $j_! F->G$ (as for all $V subset.eq U$, we have $F(V) ->^tilde G(V)$ as identity due to the restriction property; on the other hand, if $V subset.eq.not U$, then $0 = j_!^("pre")F(V)->G(V)$ is trivial). These maps induce a morphism of presheaves $j_!^("pre") F->G$, such that it's an isomorphism on all stalk (because outside of $U$ the stalks are both $0$, while in $U$ the stalk is given by $F->G|_U$ which is identity). Hence, the sheafification $j_!F -> G$ must be an isomorphism, just because sheafification preserves maps on stalks (so this morphism is isomorphism on all stalks).

    \ 

  + 
]