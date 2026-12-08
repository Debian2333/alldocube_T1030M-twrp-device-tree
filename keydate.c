#include <stdio.h>
#include <stdint.h>

int main(void)
{
    FILE *fp = fopen(
        "/metadata/vold/metadata_encryption/key/keymaster_key_blob",
        "rb"
    );

    if (!fp) {
        perror("fopen");
        return 1;
    }
    
// YUE~    
    

    unsigned char b[4];
    unsigned char tag[4] = {0xC2, 0x02, 0x00, 0x30};
    unsigned char w[4];
    int c, i = 0;

    while ((c = fgetc(fp)) != EOF) {
        w[i++ % 4] = c;

        if (i >= 4 &&
            w[(i - 4) % 4] == tag[0] &&
            w[(i - 3) % 4] == tag[1] &&
            w[(i - 2) % 4] == tag[2] &&
            w[(i - 1) % 4] == tag[3]) {

            if (fread(b, 1, 4, fp) != 4)
                break;

            uint32_t v = b[0] | (b[1] << 8) |
                         (b[2] << 16) | (b[3] << 24);

            printf("OS_PATCHLEVEL: %u-%02u\n",
                   v / 100, v % 100);
        }
    }

    fclose(fp);
    return 0;
}