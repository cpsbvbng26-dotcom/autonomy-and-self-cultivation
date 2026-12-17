theory Core
  imports Main
begin

text \<open>Philosophy core, logical skeleton only.
  Checked claims are implications / countermodels / consistency of
  definitions and premises.  No normative or empirical claim itself
  (e.g. that any obligation actually holds) is proved here.\<close>

section \<open>1. No entailment without a bridge premise\<close>

text \<open>Function and necessity alone do not entail obligation:
  there is a countermodel (function and necessity true,
  obligation false), so the universal entailment is refutable.\<close>
theorem nobility_no_entailment:
  "\<not> (\<forall>function necessity obligation. function \<longrightarrow> necessity \<longrightarrow> obligation)"
  by blast

section \<open>2. Entailment with an explicit bridge premise\<close>

theorem nobility_with_bridge:
  "(function \<longrightarrow> necessity \<longrightarrow> bridge \<longrightarrow> obligation) \<Longrightarrow>
   function \<Longrightarrow> necessity \<Longrightarrow> bridge \<Longrightarrow> obligation"
  by blast

section \<open>3. Fragmentarian autonomy is consistent\<close>

text \<open>Autonomy without integration is satisfiable, hence consistent.\<close>
theorem fragmentarian_consistent:
  "\<exists>autonomy integration. autonomy \<and> \<not> integration"
  by blast

section \<open>4. Sovereignty as non-domination\<close>

definition Sovereign :: "bool \<Rightarrow> bool" where
  "Sovereign dominates = (\<not> dominates)"

theorem sovereign_not_dominating:
  "Sovereign dominates \<Longrightarrow> \<not> dominates"
  by (simp add: Sovereign_def)

theorem sovereign_iff_not_dominating:
  "Sovereign dominates \<longleftrightarrow> \<not> dominates"
  by (simp add: Sovereign_def)

section \<open>5. Special-case relation is transitive when assumed so\<close>

theorem special_case_transitive:
  "R a b \<Longrightarrow> R b c \<Longrightarrow> (\<forall>x y z. R x y \<longrightarrow> R y z \<longrightarrow> R x z) \<Longrightarrow> R a c"
  by blast

end
