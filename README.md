# ezkill 🔪

**Easily kill all processes running on a specific port**

A simple, powerful command-line tool to quickly free up ports by terminating all processes using them.

## Why ezkill?

### The Problem

Have you ever encountered this frustrating error?

```bash
Error: listen EADDRINUSE: address already in use :::3000
```

Or spent time manually finding and killing processes?

```bash
# The old way - tedious and error-prone
lsof -i:3000
kill -9 <pid>
# Repeat for each process...
```

### The Solution

With `ezkill`, it's just one command:

```bash
ezkill 3000
```

**Done!** All processes on port 3000 are terminated.

## Before vs After

### ❌ Before (Without ezkill)

```bash
# Step 1: Find what's using the port
$ lsof -i:3000
COMMAND   PID USER   FD   TYPE DEVICE SIZE/OFF NODE NAME
node    12345 jorge   23u  IPv4 0x...      0t0  TCP *:3000 (LISTEN)
node    12346 jorge   24u  IPv4 0x...      0t0  TCP *:3000 (LISTEN)

# Step 2: Manually kill each process
$ kill -9 12345
$ kill -9 12346

# Step 3: Verify it's free
$ lsof -i:3000
# (hopefully empty now)
```

**Time taken:** ~30-60 seconds  
**Commands:** 3-5+  
**Error-prone:** Yes (typos, wrong PIDs, etc.)

### ✅ After (With ezkill)

```bash
$ ezkill 3000
Found processes on port 3000:
node    12345 jorge   23u  IPv4 0x...      0t0  TCP *:3000 (LISTEN)
node    12346 jorge   24u  IPv4 0x...      0t0  TCP *:3000 (LISTEN)
Killing processes...
✓ Killed process 12345
✓ Killed process 12346
Done! Port 3000 is now free.
```

**Time taken:** ~2 seconds  
**Commands:** 1  
**Error-prone:** No (handles everything automatically)

## Features

- 🚀 **Fast**: One command, instant results
- 🎯 **Accurate**: Finds and kills ALL processes on the port
- 🛡️ **Safe**: Validates input and shows what will be killed
- 💬 **Informative**: Clear feedback on what's happening
- 🔧 **Cross-platform**: Works on macOS and Linux
- ✨ **Zero dependencies**: Uses built-in system tools

## Installation

### Option 1: Add to PATH (Recommended)

1. Clone or download this repository
2. Make the script executable:
   ```bash
   chmod +x ezkill.sh
   ```
3. Add to your PATH (choose one):

   **For bash:**

   ```bash
   echo 'export PATH="$PATH:/Users/jorge/projects/ezkill"' >> ~/.bashrc
   source ~/.bashrc
   ```

   **For zsh:**

   ```bash
   echo 'export PATH="$PATH:/Users/jorge/projects/ezkill"' >> ~/.zshrc
   source ~/.zshrc
   ```

4. Create a symlink (optional, for cleaner command):
   ```bash
   ln -s /Users/jorge/projects/ezkill/ezkill.sh /usr/local/bin/ezkill
   ```

### Option 2: Shell Function (Quick Setup)

Add to your `~/.zshrc` or `~/.bashrc`:

```bash
ezkill() {
    if [ -z "$1" ]; then
        echo "Usage: ezkill <port>"
        return 1
    fi
    PIDS=$(lsof -ti:$1 2>/dev/null)
    if [ -z "$PIDS" ]; then
        echo "No processes found on port $1"
        return 0
    fi
    echo "Killing processes on port $1:"
    lsof -i:$1 2>/dev/null
    kill -9 $PIDS
    echo "Done!"
}
```

Then reload your shell:

```bash
source ~/.zshrc  # or source ~/.bashrc
```

## Usage

```bash
ezkill <port>
```

### Examples

```bash
# Kill processes on port 3000
ezkill 3000

# Kill processes on port 8080
ezkill 8080

# Kill processes on port 5432 (PostgreSQL)
ezkill 5432
```

## How It Works

1. **Validates input**: Ensures port is a valid number (1-65535)
2. **Finds processes**: Uses `lsof -ti:<port>` to find all PIDs using the port
3. **Shows info**: Displays what processes will be killed
4. **Kills processes**: Terminates all found processes with `kill -9`
5. **Confirms**: Shows success/failure for each process

## Requirements

- macOS or Linux
- `lsof` command (usually pre-installed)
- `bash` shell

## Common Use Cases

- **Development**: Free up ports when servers don't shut down cleanly
- **Testing**: Quickly reset ports between test runs
- **Debugging**: Clear stuck processes blocking ports
- **CI/CD**: Clean up ports in automated environments

## Troubleshooting

### "No processes found on port X"

The port is already free. Nothing to do!

### "Permission denied"

You may need `sudo` for processes owned by other users:

```bash
sudo ezkill 3000
```

### "Command not found"

Make sure the script is in your PATH or use the full path:

```bash
/path/to/ezkill.sh 3000
```

## License

MIT License - feel free to use and modify as needed!

## Contributing

Contributions welcome! Feel free to:

- Report bugs
- Suggest improvements
- Submit pull requests

---

**Made with ❤️ for developers who just want their ports free**
