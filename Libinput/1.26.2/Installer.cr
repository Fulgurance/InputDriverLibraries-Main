class Target < ISM::Software
    
    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback                                  \
                                    --reconfigure                           \
                                    #{@buildDirectoryNames["MainBuild"]}    \
                                    --prefix=/usr                           \
                                    --buildtype=release                     \
                                    -Ddebug-gui=false                       \
                                    -Dtests=false                           \
                                    -Ddocumentation=false                   \
                                    -Dlibwacom=false                        \
                                    -Dudev-dir=/usr/lib/udev                \
                                    -Ddebug-gui=false",
                        path:       sourcePath)
    end
    
    def build
        super

        runNinjaCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
