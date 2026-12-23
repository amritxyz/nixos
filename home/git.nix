{ ... }:
{
	programs.git = {
		enable = true;
		userName = "amrit";
		userEmail = "amrit44404@proton.me";

		lfs.enable = true;

		extraConfig = {
			core.editor = "nvim";
			init.defaultBranch = "main";
			submodule.recurse = true;

			gpg.program = "gpg";
			commit.gpgSign = false;

			filter.lfs = {
				clean = "git-lfs clean -- %f";
				smudge = "git-lfs smudge -- %f";
				process = "git-lfs filter-process";
				required = true;
			};
		};

		signing = {
			key = "A9270035C275E44C";
			signByDefault = false;
		};
	};
}
