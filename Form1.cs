namespace MoscoviumPhotos
{
    public partial class Form1 : Form
    {
        public Form1(string[] args)
        {
            InitializeComponent();

            if (args.Length > 0 && File.Exists(args[0]))
            {
                pictureBox1.ImageLocation = args[0];
                Text = $"{Path.GetFileName(args[0])} - Moscovium Photos";
            }
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }
    }
}
