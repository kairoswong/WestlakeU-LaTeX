use Cwd qw(getcwd);

# Keep editor and command-line builds on the same XeLaTeX defaults.
$pdf_mode = 5;
$xelatex = 'xelatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';
$lualatex = 'lualatex -interaction=nonstopmode -halt-on-error -synctex=1 %O %S';

my $project_root = getcwd();
ensure_path('TEXINPUTS', "$project_root/style//");

$do_cd = 1;
$out_dir = $ENV{WESTLAKEU_OUTDIR} || "$project_root/.build";
