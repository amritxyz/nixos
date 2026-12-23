{ lib, ... }:
{
	disko.devices = {
		disk = {
			main = {
				type = "disk";
				device = lib.mkDefault "/dev/nvme0n1";

				content = {
					type = "gpt";

					partitions = {
						ESP = {
							priority = 1;
							size = "1G";
							type = "EF00";

							content = {
								type = "filesystem";
								format = "vfat";
								mountpoint = "/boot";
								mountOptions = [ "umask=0077" ];
							};
						};

						swap = {
							priority = 2;
							size = "16G";
							type = "8200";

							content = {
								type = "swap";
								discardPolicy = "both";
							};
						};

						root = {
							priority = 3;
							size = "100%";
							type = "8300";

							content = {
								type = "filesystem";
								format = "ext4";
								mountpoint = "/";
							};
						};
					};
				};
			};
		};
	};
}
