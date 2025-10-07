import React from 'react';
import { Button } from './Button';

export default {
  title: 'Components/Button',
  component: Button,
};

const Template = (args) => <div style={{width: 240}}><Button {...args} /></div>;

export const Primary = Template.bind({});
Primary.args = {
  label: 'Send',
  onClick: () => alert('clicked'),
};

export const LongLabel = Template.bind({});
LongLabel.args = {
  label: 'Confirm and Send Payment',
};
