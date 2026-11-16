{pkgs, ...} : {
	home.packages = [pkgs.usbmuxd pkgs.iloader pkgs.libimobiledevice];
}
