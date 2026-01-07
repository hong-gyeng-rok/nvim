-- ~/.config/nvim/lua/plugins/project.lua

return {
  "ahmedkhalf/project.nvim",
  config = function()
    require("project_nvim").setup({
      -- 프로젝트 루트를 감지하는 방법 설정
      -- "lsp"는 LSP 클라이언트가 제공하는 정보를 사용
      -- "pattern"은 지정된 파일/폴더 패턴을 사용
      detection_methods = { "lsp", "pattern" },
      -- 프로젝트 루트를 나타내는 파일/폴더 패턴
      patterns = { ".git", "Makefile", "package.json", "Cargo.toml", ".Rproj" },
      -- 프로젝트를 열 때 자동으로 디렉토리를 변경할지 여부
      -- true로 설정하면 Neovim이 항상 프로젝트 루트에서 시작
      -- false로 설정하면 수동으로 `:ProjectRoot` 명령어를 사용해야 함
      -- 기본적으로 true를 권장합니다.
      datapath = vim.fn.stdpath("data"), -- 프로젝트 데이터 저장 경로
    })
  end,
}
