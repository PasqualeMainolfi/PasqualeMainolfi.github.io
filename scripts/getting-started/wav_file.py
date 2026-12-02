import math

SR = 44100
DUR = 3.0
N_CHANNELS = 1
BITS_PER_SAMPLE = 16
N_SAMPLES = int(SR * DUR * N_CHANNELS)
FULL_DATABITS = N_SAMPLES * BITS_PER_SAMPLE
FULL_DATABYTES = FULL_DATABITS // 8
HEADER_SIZE_BYTES = 44
FILE_SIZE = FULL_DATABYTES - 8


def main():
    with open("test_sine.wav", "wb") as f:
        FILE_TYPE_BLOCID = b'RIFF'
        f.write(FILE_TYPE_BLOCID)
        FILE_SIZE_DATA = (FILE_SIZE).to_bytes(4, byteorder='little')
        f.write(FILE_SIZE_DATA)
        FILE_FORMAT_ID = b'WAVE'
        f.write(FILE_FORMAT_ID)

        FORMAT_BLOCID = b'fmt '
        f.write(FORMAT_BLOCID)
        BLOC_SIZE = (16).to_bytes(4, byteorder='little')
        f.write(BLOC_SIZE)
        AUDIO_FORMAT = (1).to_bytes(2, byteorder='little')
        f.write(AUDIO_FORMAT)
        NBR_CHANNELS = (N_CHANNELS).to_bytes(2, byteorder='little')
        f.write(NBR_CHANNELS)
        FREQUENCY = (SR).to_bytes(4, byteorder='little')
        f.write(FREQUENCY)
        BYTE_PERSEC = (SR * (N_CHANNELS * BITS_PER_SAMPLE // 8)).to_bytes(4, byteorder= 'little')
        f.write(BYTE_PERSEC)
        BYTE_PER_BLOC = (N_CHANNELS * BITS_PER_SAMPLE // 8).to_bytes(2, byteorder= 'little')
        f.write(BYTE_PER_BLOC)
        N_BITS_PER_SAMPLE = (BITS_PER_SAMPLE).to_bytes(2, byteorder= 'little')
        f.write(N_BITS_PER_SAMPLE)

        DATA_BLOCID = b'data'
        f.write(DATA_BLOCID)

        for i in range(N_SAMPLES):
            y = 0.707 * math.sin(2.0 * math.pi * 220.0 * i / SR)
            y = int(y * (2 ** (BITS_PER_SAMPLE - 1))).to_bytes(2, byteorder='little', signed=True)
            f.write(y)
        f.write(b'fanculo chi ascolta')

if __name__ == "__main__":
    main()
