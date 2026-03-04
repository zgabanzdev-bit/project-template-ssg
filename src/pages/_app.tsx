import { Global, css } from '@emotion/react';
import { CssBaseline, ThemeProvider } from '@mui/material';
import { theme } from 'core/theme';
import type { AppProps } from 'next/app';

const globalStyles = css({
  '#__next': {
    height: '100%',
  },
});

export default function App({ Component, pageProps }: AppProps) {
  return (
    <ThemeProvider theme={theme}>
      <CssBaseline />
      <Component {...pageProps} />
      <Global styles={globalStyles} />
    </ThemeProvider>
  );
}
