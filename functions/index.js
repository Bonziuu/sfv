import express from 'express';
import multer from 'multer';
import dotenv from 'dotenv';
import ffmpeg from 'fluent-ffmpeg';
import ffmpegPath from 'ffmpeg-static';
import fetch from 'node-fetch';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

dotenv.config();
const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const app = express();
const upload = multer({ dest: 'uploads/' });
ffmpeg.setFfmpegPath(ffmpegPath || 'ffmpeg');

const PORT = process.env.PORT || 8080;

app.get('/', (req, res) => res.json({ ok: true, name: 'SFV STT Backend', provider: process.env.PROVIDER || 'none' }));

// POST /transcribe (multipart/form-data: file=media)
app.post('/transcribe', upload.single('file'), async (req, res) => {
  try {
    const mediaPath = req.file.path;
    const wavOut = path.join('uploads', `${req.file.filename}.wav`);

    // Extract mono 16kHz wav
    await new Promise((resolve, reject) => {
      ffmpeg(mediaPath)
        .audioChannels(1)
        .audioFrequency(16000)
        .toFormat('wav')
        .on('end', resolve)
        .on('error', reject)
        .save(wavOut);
    });

    // Call STT provider
    const provider = (process.env.PROVIDER || 'echo').toLowerCase();
    let segments = [];

    if (provider === 'echo') {
      segments = [
        { text: 'Przykładowe', startMs: 0, endMs: 700 },
        { text: 'napisy', startMs: 700, endMs: 1200 },
        { text: 'do edycji.', startMs: 1200, endMs: 2000 },
      ];
    } else if (provider === 'deepgram') {
      const resp = await fetch('https://api.deepgram.com/v1/listen?model=nova-2-general', {
        method: 'POST',
        headers: { 'Authorization': `Token ${process.env.STT_API_KEY}` },
        body: fs.createReadStream(wavOut)
      });
      const data = await resp.json();
      // TODO: mapuj wynik Deepgram do segmentów
      segments = [{ text: data?.results?.channels?.[0]?.alternatives?.[0]?.transcript || 'transkrypcja', startMs: 0, endMs: 2000 }];
    } else if (provider === 'google') {
      // TODO: wywołaj Google Speech-to-Text (REST) — wymaga tokena i formatu JSON
      segments = [{ text: 'google-stt: TODO', startMs: 0, endMs: 2000 }];
    }

    // Build SRT
    const srt = segments.map((s, i) => {
      const fmt = (ms) => {
        const z = (n) => String(n).padStart(2, '0');
        const h = Math.floor(ms/3600000), m = Math.floor(ms%3600000/60000), sec = Math.floor(ms%60000/1000), msRem = ms%1000;
        return `${z(h)}:${z(m)}:${z(sec)},${String(msRem).padStart(3,'0')}`;
      };
      return `${i+1}\n${fmt(s.startMs)} --> ${fmt(s.endMs)}\n${s.text}\n`;
    }).join('\n');

    res.json({ segments, srt });
  } catch (e) {
    console.error(e);
    res.status(500).json({ error: String(e) });
  }
});

app.listen(PORT, () => console.log(`STT backend listening on ${PORT}`));
