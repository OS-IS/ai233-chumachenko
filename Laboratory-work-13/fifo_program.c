#include <stdio.h>
#include <stdlib.h>
#include <unistd.h> 
#include <sys/types.h>
#include <sys/stat.h>
#include <fcntl.h>

int main() {
	mkfifo("chumachenko", 0660);

	if (fork() == 0) {
		int fifo_fd = open("chumachenko", O_WRONLY);
		FILE *ls_output= popen ("tail uname --help", "r"); 
		char buffer [256];
		ssize_t bytes_read;
		while ((bytes_read = fread(buffer, 1, sizeof(buffer), ls_output)) > 0) {
			write(fifo_fd, buffer, bytes_read);
		}
		pclose(ls_output);
		close(fifo_fd);
		exit(0);
	} else {
		int fifo_fd = open("chumachenko", O_RDONLY); 
		char buffer [256];
		ssize_t bytes_read;
		while ((bytes_read = read(fifo_fd, buffer, sizeof(buffer))) > 0) {
			fwrite(buffer, 1, bytes_read, stdout);
		}
		close(fifo_fd);
		wait(NULL);
		remove ("chumachenko");
	}
	return 0;
}

