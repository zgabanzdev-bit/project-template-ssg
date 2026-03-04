import breakpoints from './breakpoints';
import components from './components';
import palette from './palette';
import spacing from './spacing';
import typography from './typography';
import zIndex from './zIndex';
import { createTheme } from '@mui/material';

export const theme = createTheme({
  components,
  palette,
  spacing,
  breakpoints,
  typography,
  zIndex,
});

export default theme;
