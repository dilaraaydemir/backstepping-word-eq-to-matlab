cd(fileparts(mfilename('fullpath')));
checkDir = pwd;
checkScripts = {'chk_document.m', 'verify_tracking.m', 'analysis_tracking.m'};
fid = fopen('analysis_results.md', 'a');
fprintf(fid, '\n## Run %s\n', char(datetime('now', 'Format', 'yyyy-MM-dd HH:mm:ss')));
for kScript = 1:numel(checkScripts)
    txt = runIsolated(fullfile(checkDir, checkScripts{kScript}));   % own workspace: no variable clashes
    cd(checkDir);
    fprintf(fid, '\n### %s\n\n```\n%s```\n', checkScripts{kScript}, txt);
    fprintf('%s\n%s\n', checkScripts{kScript}, txt);
end
fclose(fid);

function txt = runIsolated(scriptPath)
txt = evalc('run(scriptPath)');
end
