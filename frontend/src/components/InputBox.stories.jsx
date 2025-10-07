import React from 'react';
import { InputBox } from './InputBox';

export default {
  title: 'Components/InputBox',
  component: InputBox,
};

const Template = (args) => <div style={{width: 360}}><InputBox {...args} /></div>;

export const Default = Template.bind({});
Default.args = {
  label: 'Account ID',
  placeholder: 'Enter account id',
  onChange: (e) => console.log('change', e.target.value),
};

export const Empty = Template.bind({});
Empty.args = {
  label: 'Optional note',
  placeholder: '',
};
