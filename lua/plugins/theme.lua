return {
  -- LazyVim의 기본 테마인 tokyonight의 설정을 수정합니다.
  {
    "folke/tokyonight.nvim",
    opts = {
      -- 이 옵션 하나로 배경이 투명해집니다.
      transparent = true,
      styles = {
        -- 사이드바나 플로팅 창의 배경도 투명하게 만듭니다.
        sidebars = "transparent",
        floats = "transparent",
      },
    },
  },
}
